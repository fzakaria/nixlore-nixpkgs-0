From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixpkgs-plugin-update: improve tag fallback handling
Date: Tue, 19 May 2026 16:36:08 +0000
Message-ID: <521998.patch.cfca47c969a4@nixpkgs.nixlore.dev>
In-Reply-To: <521998@nixpkgs.nixlore.dev>
References: <521998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521998/commits/cfca47c969a4eb45e9b425d555da0440e37dee42
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fall back to the existing tag feed/git path when GitHub GraphQL returns an empty refs page, instead of treating the transient empty API result as authoritative no-tags state.

Accept SemVer build metadata in normalized release tags, e.g. v1.0.0+build.

Add regression coverage for malformed GraphQL payloads, noisy tag ordering, SemVer tag variants, redirects, cache fixtures, and GitHub prefetch dispatch.
---
 .../src/nixpkgs_plugin_update/__init__.py     |  42 ++-
 .../tests/test_github.py                      | 252 +++++++++++----
 .../nixpkgs-plugin-update/tests/test_tags.py  |  57 ++--
 .../tests/test_targets.py                     | 297 ++++++++++++++----
 4 files changed, 494 insertions(+), 154 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index ac1944ef35e1..a42ba867ee2c 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -40,7 +40,7 @@ AUTO_BRANCH = ""
 VERSION_DATE_PATTERN = re.compile(r"(\d{4}-\d{2}-\d{2})$")
 VERSION_TAG_PATTERN = re.compile(r"^(.+?)-unstable-")
 NON_RELEASE_TAG_PREFIXES = ("pre-",)
-RELEASE_VERSION_PATTERN = re.compile(r"^[^\d]*(\d[\w.@-]*)$")
+RELEASE_VERSION_PATTERN = re.compile(r"^[^\d]*(\d[\w.@+-]*)$")
 
 LOG_LEVELS = {
     logging.getLevelName(level): level
@@ -127,8 +127,18 @@ def select_latest_tag(
 
 def first_release_tag(tags: list[str]) -> str | None:
     for tag in tags:
-        if normalize_release_version(tag) is not None:
-            return tag
+        normalized_tag = normalize_release_version(tag)
+        if normalized_tag is None:
+            continue
+
+        try:
+            version = parse_version(normalized_tag)
+            if version.is_prerelease or version.is_devrelease:
+                continue
+        except InvalidVersion:
+            pass
+
+        return tag
 
     return None
 
@@ -419,7 +429,7 @@ class RepoGitHub(Repo):
 
             recent_tags = [node["name"] for node in repo["refs"]["nodes"]]
             if not recent_tags:
-                return None
+                return self._get_latest_tag_from_fallbacks()
 
             latest_tag = first_release_tag(recent_tags)
             return latest_tag if latest_tag is not None else recent_tags[0]
@@ -634,6 +644,29 @@ def make_unstable_version(date: datetime, last_tag: str | None) -> str:
     return f"{tag_part}-unstable-{date_str}"
 
 
+def newer_version_tag(first_tag: str | None, second_tag: str | None) -> str | None:
+    if first_tag is None:
+        return second_tag
+    if second_tag is None:
+        return first_tag
+
+    first_version = normalize_release_version(first_tag)
+    second_version = normalize_release_version(second_tag)
+    if first_version is None:
+        return second_tag
+    if second_version is None:
+        return first_tag
+
+    try:
+        return (
+            first_tag
+            if parse_version(first_version) >= parse_version(second_version)
+            else second_tag
+        )
+    except InvalidVersion:
+        return first_tag if first_version >= second_version else second_tag
+
+
 def get_commit_target(
     repo: Repo,
     branch: str,
@@ -673,6 +706,7 @@ def select_plugin_target(
             and current_plugin.tag is None
             and current_plugin.date.date() > release_date.date()
         ):
+            latest_tag = newer_version_tag(current_plugin.last_tag, latest_tag)
             return get_commit_target(plugin_desc.repo, "HEAD", latest_tag)
 
     return release_commit, release_date, release_version, latest_tag
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
index 889bcdf025ff..caa5e642df1d 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
@@ -14,6 +14,14 @@ from helpers import (
 )
 
 
+def assert_git_tags_called_once(git_tags: Mock, repo: update.RepoGitHub) -> None:
+    git_tags.assert_called_once_with(
+        ["git", "ls-remote", "--tags", "--refs", repo.uri],
+        stderr=subprocess.STDOUT,
+        timeout=10,
+    )
+
+
 def test_github_execute_graphql_sends_expected_request(
     monkeypatch: pytest.MonkeyPatch,
 ) -> None:
@@ -103,6 +111,7 @@ def test_github_get_latest_tag_sends_real_graphql_tag_query(
     request, _timeout = requests[0]
     payload = json.loads(request.data or b"{}")
     assert 'refs(refPrefix: "refs/tags/", first: 20' in payload["query"]
+    assert "direction: DESC" in payload["query"]
     assert "TAG_COMMIT_DATE" in payload["query"]
     assert "name" in payload["query"]
 
@@ -112,18 +121,128 @@ def test_github_get_latest_tag_falls_back_on_rate_limit(
 ) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
     repo.token = "token"
-    monkeypatch.setattr(
-        repo,
-        "_execute_graphql",
-        Mock(return_value={"errors": [{"type": "RATE_LIMIT"}]}),
-    )
-    monkeypatch.setattr(
-        repo,
-        "_get_latest_tag_from_fallbacks",
-        Mock(return_value="v1.0.0"),
+    calls: list[tuple[str, object]] = []
+    graphql = Mock(
+        side_effect=lambda query, variables: (
+            calls.append(("graphql", variables)) or {"errors": [{"type": "RATE_LIMIT"}]}
+        )
     )
+    fallback = Mock(side_effect=lambda: calls.append(("fallback", None)) or "v1.0.0")
+    monkeypatch.setattr(repo, "_execute_graphql", graphql)
+    monkeypatch.setattr(repo, "_get_latest_tag_from_fallbacks", fallback)
 
     assert repo.get_latest_tag() == "v1.0.0"
+    assert calls == [
+        ("graphql", {"owner": "owner", "name": "repo"}),
+        ("fallback", None),
+    ]
+    graphql.assert_called_once()
+    fallback.assert_called_once_with()
+
+
+@pytest.mark.parametrize(
+    "graphql_response",
+    [
+        {"data": {"repository": None}},
+        {"data": {"repository": {"refs": None}}},
+        {"data": {"repository": {"refs": {}}}},
+        {"data": {"repository": {"refs": {"nodes": []}}}},
+        {"data": {"repository": {"refs": {"nodes": [{"missing": "name"}]}}}},
+        {"errors": [{"message": "backend temporarily unavailable"}]},
+    ],
+)
+def test_github_get_latest_tag_falls_back_on_realistic_bad_graphql_payloads(
+    monkeypatch: pytest.MonkeyPatch, graphql_response: dict[str, object]
+) -> None:
+    repo = update.RepoGitHub("owner", "repo", "")
+    repo.token = "token"
+    calls: list[tuple[str, object]] = []
+    graphql = Mock(
+        side_effect=lambda query, variables: (
+            calls.append(("graphql", variables)) or graphql_response
+        )
+    )
+    fallback = Mock(side_effect=lambda: calls.append(("fallback", None)) or "v1.2.3")
+    monkeypatch.setattr(repo, "_execute_graphql", graphql)
+    monkeypatch.setattr(repo, "_get_latest_tag_from_fallbacks", fallback)
+
+    assert repo.get_latest_tag() == "v1.2.3"
+    assert calls == [
+        ("graphql", {"owner": "owner", "name": "repo"}),
+        ("fallback", None),
+    ]
+    graphql.assert_called_once()
+    fallback.assert_called_once_with()
+
+
+@pytest.mark.parametrize(
+    (
+        "graphql_result",
+        "atom_result",
+        "expected_tag",
+        "expect_git_fallback",
+    ),
+    [
+        pytest.param(
+            graphql_tags(),
+            atom_feed("nightly", "v2.0.0"),
+            "v2.0.0",
+            False,
+            id="empty-graphql-uses-atom",
+        ),
+        pytest.param(
+            {"errors": [{"message": "backend unavailable"}]},
+            b"<feed",
+            "v2.0.0",
+            True,
+            id="bad-graphql-and-atom-use-git",
+        ),
+        pytest.param(
+            urllib.error.URLError("offline"),
+            atom_feed("v1.2.3"),
+            "v1.2.3",
+            False,
+            id="graphql-transport-error-uses-atom",
+        ),
+    ],
+)
+def test_github_get_latest_tag_fallback_call_order(
+    monkeypatch: pytest.MonkeyPatch,
+    graphql_result: dict[str, object] | urllib.error.URLError,
+    atom_result: bytes,
+    expected_tag: str,
+    expect_git_fallback: bool,
+) -> None:
+    repo = update.RepoGitHub("owner", "repo", "")
+    repo.token = "token"
+    calls: list[str] = []
+    git_tags = Mock(return_value=git_ls_remote_tags("v1.9.0", "v2.0.0"))
+
+    def fake_urlopen(
+        request: urllib.request.Request, timeout: int
+    ) -> JsonResponse | BinaryResponse:
+        calls.append(request.full_url)
+        assert timeout == 10
+        if request.full_url == "https://api.github.com/graphql":
+            if isinstance(graphql_result, urllib.error.URLError):
+                raise graphql_result
+            return JsonResponse(graphql_result)
+        if request.full_url == GITHUB_TAGS_ATOM_URL:
+            return BinaryResponse(atom_result)
+        raise AssertionError(f"unexpected request: {request.full_url}")
+
+    monkeypatch.setattr(update.urllib.request, "urlopen", fake_urlopen)
+    monkeypatch.setattr(update.subprocess, "check_output", git_tags)
+
+    assert repo.get_latest_tag() == expected_tag
+    assert calls == [
+        "https://api.github.com/graphql",
+        GITHUB_TAGS_ATOM_URL,
+    ]
+    if expect_git_fallback:
+        assert_git_tags_called_once(git_tags, repo)
+    else:
+        git_tags.assert_not_called()
 
 
 def test_github_get_latest_tag_raises_on_bad_auth(
@@ -143,23 +262,14 @@ def test_github_get_latest_tag_raises_on_bad_auth(
 
 def test_github_recent_tags_parses_atom_feed(monkeypatch: pytest.MonkeyPatch) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
-    xml = b"""<?xml version="1.0" encoding="utf-8"?>
-    <feed xmlns="http://www.w3.org/2005/Atom">
-      <entry>
-        <link href="https://github.com/owner/repo/releases/tag/nightly" />
-      </entry>
-      <entry>
-        <link href="https://github.com/owner/repo/releases/tag/v1.2.3" />
-      </entry>
-    </feed>
-    """
-    monkeypatch.setattr(
-        update.urllib.request,
-        "urlopen",
-        Mock(return_value=BinaryResponse(xml)),
-    )
+    urlopen = Mock(return_value=BinaryResponse(atom_feed("nightly", "v1.2.3")))
+    monkeypatch.setattr(update.urllib.request, "urlopen", urlopen)
 
     assert repo._get_recent_tags_from_atom() == ["nightly", "v1.2.3"]
+    request = urlopen.call_args.args[0]
+    assert isinstance(request, urllib.request.Request)
+    assert request.full_url == GITHUB_TAGS_ATOM_URL
+    assert urlopen.call_args.kwargs == {"timeout": 10}
 
 
 def test_github_recent_tags_ignores_incomplete_atom_entries(
@@ -192,55 +302,80 @@ def test_github_fallback_tag_feed_selects_first_release(
     monkeypatch: pytest.MonkeyPatch,
 ) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
-    monkeypatch.setattr(
-        repo,
-        "_get_recent_tags_from_atom",
-        Mock(return_value=["nightly", "v1.2.0", "v1.3.0"]),
-    )
+    atom = Mock(return_value=["v1.2.0-rc1", "nightly", "v1.2.0", "v1.3.0"])
+    git_tags = Mock()
+    monkeypatch.setattr(repo, "_get_recent_tags_from_atom", atom)
+    monkeypatch.setattr(update.subprocess, "check_output", git_tags)
 
     assert repo._get_latest_tag_from_fallbacks() == "v1.2.0"
+    atom.assert_called_once_with()
+    git_tags.assert_not_called()
+
+
+def test_github_fallback_tag_feed_retries_atom_before_git(
+    monkeypatch: pytest.MonkeyPatch,
+) -> None:
+    repo = update.RepoGitHub("owner", "repo", "")
+    urlopen = Mock(side_effect=urllib.error.URLError("offline"))
+    sleep = Mock()
+    git_tags = Mock(return_value=git_ls_remote_tags("v1.9.0", "v2.0.0"))
+    monkeypatch.setattr(update.urllib.request, "urlopen", urlopen)
+    monkeypatch.setattr(update.time, "sleep", sleep)
+    monkeypatch.setattr(update.subprocess, "check_output", git_tags)
+
+    assert repo._get_latest_tag_from_fallbacks() == "v2.0.0"
+    assert urlopen.call_count == 4
+    assert [call.args[0].full_url for call in urlopen.call_args_list] == [
+        GITHUB_TAGS_ATOM_URL,
+        GITHUB_TAGS_ATOM_URL,
+        GITHUB_TAGS_ATOM_URL,
+        GITHUB_TAGS_ATOM_URL,
+    ]
+    assert [call.kwargs for call in urlopen.call_args_list] == [
+        {"timeout": 10},
+        {"timeout": 10},
+        {"timeout": 10},
+        {"timeout": 10},
+    ]
+    assert [call.args[0] for call in sleep.call_args_list] == [3, 6, 12]
+    assert_git_tags_called_once(git_tags, repo)
 
 
 def test_github_fallback_tag_feed_uses_git_tags_when_atom_is_malformed(
     monkeypatch: pytest.MonkeyPatch,
 ) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
-    monkeypatch.setattr(
-        repo,
-        "_get_recent_tags_from_atom",
-        Mock(side_effect=update.ET.ParseError("bad xml")),
-    )
-    monkeypatch.setattr(
-        update.subprocess,
-        "check_output",
-        Mock(
-            return_value=(
-                b"0000000000000000000000000000000000000000\trefs/tags/nightly\n"
-                b"1111111111111111111111111111111111111111\trefs/tags/v1.2.0\n"
-                b"2222222222222222222222222222222222222222\trefs/tags/v1.3.0\n"
-            )
-        ),
+    atom = Mock(side_effect=update.ET.ParseError("bad xml"))
+    git_tags = Mock(
+        return_value=git_ls_remote_tags(
+            "v1.9.9",
+            "nightly",
+            "v1.10.0-rc1",
+            "sign-test",
+            "v1.10.0",
+            "v1.2.0",
+        )
     )
+    monkeypatch.setattr(repo, "_get_recent_tags_from_atom", atom)
+    monkeypatch.setattr(update.subprocess, "check_output", git_tags)
 
-    assert repo._get_latest_tag_from_fallbacks() == "v1.3.0"
+    assert repo._get_latest_tag_from_fallbacks() == "v1.10.0"
+    atom.assert_called_once_with()
+    assert_git_tags_called_once(git_tags, repo)
 
 
 def test_github_fallback_tag_feed_returns_none_when_all_sources_fail(
     monkeypatch: pytest.MonkeyPatch,
 ) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
-    monkeypatch.setattr(
-        repo,
-        "_get_recent_tags_from_atom",
-        Mock(side_effect=urllib.error.URLError("offline")),
-    )
-    monkeypatch.setattr(
-        update.subprocess,
-        "check_output",
-        Mock(side_effect=subprocess.CalledProcessError(1, ["git", "ls-remote"])),
-    )
+    atom = Mock(side_effect=urllib.error.URLError("offline"))
+    git_tags = Mock(side_effect=subprocess.CalledProcessError(1, ["git", "ls-remote"]))
+    monkeypatch.setattr(repo, "_get_recent_tags_from_atom", atom)
+    monkeypatch.setattr(update.subprocess, "check_output", git_tags)
 
     assert repo._get_latest_tag_from_fallbacks() is None
+    atom.assert_called_once_with()
+    assert_git_tags_called_once(git_tags, repo)
 
 
 def test_github_latest_commit_parses_atom_feed(monkeypatch: pytest.MonkeyPatch) -> None:
@@ -253,11 +388,8 @@ def test_github_latest_commit_parses_atom_feed(monkeypatch: pytest.MonkeyPatch)
       </entry>
     </feed>
     """
-    monkeypatch.setattr(
-        update.urllib.request,
-        "urlopen",
-        Mock(return_value=BinaryResponse(xml)),
-    )
+    urlopen = Mock(return_value=BinaryResponse(xml))
+    monkeypatch.setattr(update.urllib.request, "urlopen", urlopen)
 
     assert repo.latest_commit() == (
         "abcdef123456",
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_tags.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_tags.py
index 69ad72552589..2e221e51b718 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_tags.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_tags.py
@@ -14,6 +14,9 @@ import nixpkgs_plugin_update as update
         ("v0.10.x", "0.10.x"),
         ("ver.4.2", "4.2"),
         ("vim7.4", "7.4"),
+        ("release-2024.10", "2024.10"),
+        ("v1.0.0+build", "1.0.0+build"),
+        ("v1.0.0-post1", "1.0.0-post1"),
     ],
 )
 def test_normalize_release_version_accepts_real_world_tags(
@@ -39,36 +42,21 @@ def test_normalize_release_version_rejects_non_release_tags(tag: str) -> None:
                 "nightly",
                 "sign-test",
             ],
-            update.normalize_release_version,
-        )
-        == "yocto-5.3.3"
-    )
-
-
-def test_select_latest_tag_handles_real_release_candidate_noise() -> None:
-    assert (
-        update.select_latest_tag(
-            [
-                "v0.10.0-dev",
-                "v0.10.0-rc1",
-                "v0.10.0",
-                "pre-nvim-0.10",
-                "nightly",
-            ],
-            update.normalize_release_version,
-        )
-        == "v0.10.0"
-    )
-
-
-def test_select_latest_tag_keeps_date_release_tags_comparable() -> None:
-    assert (
-        update.select_latest_tag(
-            ["2025-07-10", "2025-07-09", "2024-12-31", "stable"],
-            update.normalize_release_version,
-        )
-        == "2025-07-10"
-    )
+            "yocto-5.3.3",
+        ),
+        (
+            ["v0.10.0-dev", "v0.10.0-rc1", "v0.10.0", "pre-nvim-0.10", "nightly"],
+            "v0.10.0",
+        ),
+        (["v1.9.9", "v1.10.0-rc1", "nightly", "v1.10.0", "v1.2.0"], "v1.10.0"),
+        (["v1.0.0", "v1.0.0+build", "v1.0.0-post1", "stable"], "v1.0.0-post1"),
+        (["2025-07-10", "2025-07-09", "2024-12-31", "stable"], "2025-07-10"),
+    ],
+)
+def test_select_latest_tag_prefers_best_release_version(
+    tags: list[str], expected: str
+) -> None:
+    assert update.select_latest_tag(tags, update.normalize_release_version) == expected
 
 
 def test_select_latest_tag_falls_back_to_max_invalid_tag() -> None:
@@ -77,3 +65,12 @@ def test_select_latest_tag_falls_back_to_max_invalid_tag() -> None:
 
 def test_first_release_tag_uses_api_recency_order() -> None:
     assert update.first_release_tag(["nightly", "v1.2.0", "v1.3.0"]) == "v1.2.0"
+
+
+def test_first_release_tag_skips_prerelease_noise() -> None:
+    assert (
+        update.first_release_tag(
+            ["v0.10.0-dev", "v0.10.0-rc1", "nightly", "v0.10.0"]
+        )
+        == "v0.10.0"
+    )
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
index 452484d81567..73cc30dacec4 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
@@ -1,3 +1,4 @@
+import json
 from datetime import datetime, timezone
 from pathlib import Path
 from unittest.mock import Mock
@@ -17,66 +18,66 @@ def tag_ref(tag: str) -> str:
     return f"{update.GIT_TAGS_PREFIX}{tag}"
 
 
-def test_auto_branch_without_current_plugin_prefers_release() -> None:
-    repo = FakeRepo(
-        latest_tag="v1.1.0",
-        refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)},
-    )
-
-    assert update.select_plugin_target(plugin_desc(repo), None, "v1.1.0") == (
-        "commit-release",
-        RELEASE_DATE,
-        "1.1.0",
-        "v1.1.0",
-    )
-
-
-def test_commit_tracked_plugin_newer_than_release_stays_on_commit() -> None:
-    repo = FakeRepo(
-        latest_commit=("commit-head", HEAD_DATE),
-        refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)},
-    )
-    current = plugin(
-        version="1.0.0-unstable-2024-01-20",
-        date=datetime(2024, 1, 20, tzinfo=timezone.utc),
-    )
-
-    assert update.select_plugin_target(plugin_desc(repo), current, "v1.1.0") == (
-        "commit-head",
-        HEAD_DATE,
-        "1.1.0-unstable-2024-02-01",
-        None,
-    )
-    assert repo.latest_commit_calls == 1
-    assert repo.resolve_ref_calls == [tag_ref("v1.1.0")]
-
-
-def test_commit_tracked_plugin_equal_to_release_switches_to_release() -> None:
-    repo = FakeRepo(
-        refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)},
-    )
-    current = plugin(
-        version="1.0.0-unstable-2024-01-15",
-        date=RELEASE_DATE,
-    )
-
-    assert update.select_plugin_target(plugin_desc(repo), current, "v1.1.0") == (
-        "commit-release",
-        RELEASE_DATE,
-        "1.1.0",
-        "v1.1.0",
-    )
-
-
-def test_no_usable_release_falls_back_to_latest_commit() -> None:
-    repo = FakeRepo(latest_commit=("commit-head", HEAD_DATE))
-
-    assert update.select_plugin_target(plugin_desc(repo), None, "prerelease") == (
-        "commit-head",
-        HEAD_DATE,
-        "0-unstable-2024-02-01",
-        None,
-    )
+@pytest.mark.parametrize(
+    (
+        "repo",
+        "current",
+        "latest_tag",
+        "expected",
+    ),
+    [
+        (
+            FakeRepo(refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)}),
+            None,
+            "v1.1.0",
+            ("commit-release", RELEASE_DATE, "1.1.0", "v1.1.0"),
+        ),
+        (
+            FakeRepo(
+                latest_commit=("commit-head", HEAD_DATE),
+                refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)},
+            ),
+            plugin(
+                version="1.0.0-unstable-2024-01-20",
+                date=datetime(2024, 1, 20, tzinfo=timezone.utc),
+            ),
+            "v1.1.0",
+            ("commit-head", HEAD_DATE, "1.1.0-unstable-2024-02-01", None),
+        ),
+        (
+            FakeRepo(
+                latest_commit=("commit-head", HEAD_DATE),
+                refs={tag_ref("v1.3.1"): ("commit-release", RELEASE_DATE)},
+            ),
+            plugin(
+                version="1.4-rc1-unstable-2024-01-20",
+                date=datetime(2024, 1, 20, tzinfo=timezone.utc),
+                last_tag="1.4-rc1",
+            ),
+            "v1.3.1",
+            ("commit-head", HEAD_DATE, "1.4-rc1-unstable-2024-02-01", None),
+        ),
+        (
+            FakeRepo(refs={tag_ref("v1.1.0"): ("commit-release", RELEASE_DATE)}),
+            plugin(version="1.0.0-unstable-2024-01-15", date=RELEASE_DATE),
+            "v1.1.0",
+            ("commit-release", RELEASE_DATE, "1.1.0", "v1.1.0"),
+        ),
+        (
+            FakeRepo(latest_commit=("commit-head", HEAD_DATE)),
+            None,
+            "prerelease",
+            ("commit-head", HEAD_DATE, "0-unstable-2024-02-01", None),
+        ),
+    ],
+)
+def test_auto_branch_selects_expected_target(
+    repo: FakeRepo,
+    current: update.Plugin | None,
+    latest_tag: str,
+    expected: tuple[str, datetime, str, str | None],
+) -> None:
+    assert update.select_plugin_target(plugin_desc(repo), current, latest_tag) == expected
 
 
 def test_explicit_branch_bypasses_release_heuristic() -> None:
@@ -91,6 +92,90 @@ def test_explicit_branch_bypasses_release_heuristic() -> None:
     )
 
 
+def test_get_current_plugins_handles_realistic_mixed_eval_output(
+    monkeypatch: pytest.MonkeyPatch, tmp_path: Path
+) -> None:
+    monkeypatch.setattr(
+        update,
+        "run_nix_expr",
+        Mock(
+            return_value={
+                "friendly-name": {
+                    "pname": "actual.nvim",
+                    "version": "2.4.0",
+                    "homePage": "https://github.com/owner/actual.nvim",
+                    "checksum": {
+                        "rev": "release-commit",
+                        "submodules": False,
+                        "sha256": "sha256-release",
+                        "tag": "v2.4.0",
+                    },
+                    "license": "Apache-2.0",
+                },
+                "unstable-plugin": {
+                    "pname": "unstable-plugin",
+                    "version": "1.9.0-unstable-2024-05-06",
+                    "homePage": "https://github.com/owner/unstable-plugin",
+                    "checksum": {
+                        "rev": "unstable-commit",
+                        "submodules": True,
+                        "sha256": "sha256-unstable",
+                    },
+                },
+            }
+        ),
+    )
+    editor = update.Editor("vim", tmp_path, "unused")
+
+    plugins = editor.get_current_plugins(update.FetchConfig(1, "token"), str(tmp_path))
+
+    tagged_desc, tagged = plugins[0]
+    unstable_desc, unstable = plugins[1]
+    assert tagged_desc.name == "friendly-name"
+    assert tagged_desc.branch == update.AUTO_BRANCH
+    assert tagged_desc.repo.name == "actual.nvim"
+    assert tagged_desc.repo.token == "token"
+    assert tagged.name == "actual.nvim"
+    assert tagged.tag == "v2.4.0"
+    assert tagged.date is None
+    assert tagged.last_tag is None
+    assert tagged.license == "Apache-2.0"
+    assert unstable_desc.name == "unstable-plugin"
+    assert unstable_desc.branch == update.AUTO_BRANCH
+    assert unstable.tag is None
+    assert unstable.date == datetime(2024, 5, 6)
+    assert unstable.last_tag == "1.9.0"
+    assert unstable.has_submodules is True
+    assert unstable.license is None
+
+
+def test_get_current_plugins_rejects_unparseable_unstable_version(
+    monkeypatch: pytest.MonkeyPatch, tmp_path: Path
+) -> None:
+    monkeypatch.setattr(
+        update,
+        "run_nix_expr",
+        Mock(
+            return_value={
+                "bad-plugin": {
+                    "pname": "bad-plugin",
+                    "version": "unstable",
+                    "homePage": "https://github.com/owner/bad-plugin",
+                    "checksum": {
+                        "rev": "abcdef",
+                        "submodules": False,
+                        "sha256": "sha256-example",
+                    },
+                },
+            }
+        ),
+    )
+    editor = update.Editor("vim", tmp_path, "unused")
+
+    with pytest.raises(ValueError, match="Cannot parse unstable version"):
+        editor.get_current_plugins(update.FetchConfig(1, ""), str(tmp_path))
+
+
 def test_cache_keys_include_repo_and_selected_ref() -> None:
     current = plugin(tag="v1.2.3")
     assert (
@@ -402,6 +487,98 @@ def test_cache_store_load_round_trips_plugins(
     )
 
 
+def test_cache_load_reads_realistic_tag_and_commit_entries(
+    monkeypatch: pytest.MonkeyPatch, tmp_path: Path
+) -> None:
+    monkeypatch.setenv("XDG_CACHE_HOME", str(tmp_path))
+    cache_file_name = "nixpkgs-plugin-update-test-cache.json"
+    cache_file = tmp_path / cache_file_name
+    cache_file.write_text(
+        json.dumps(
+            {
+                "https://github.com/owner/release@refs/tags/v2.4.0": {
+                    "name": "release",
+                    "commit": "release-commit",
+                    "has_submodules": False,
+                    "sha256": "sha256-release",
+                    "version": "2.4.0",
+                    "last_tag": None,
+                    "tag": "v2.4.0",
+                    "license": "Apache-2.0",
+                },
+                "https://github.com/owner/nightly@commit-head": {
+                    "name": "nightly",
+                    "commit": "commit-head",
+                    "has_submodules": True,
+                    "sha256": "sha256-nightly",
+                    "version": "1.9.0-unstable-2024-05-06",
+                    "last_tag": "v1.9.0",
+                    "tag": None,
+                    "license": None,
+                },
+            }
+        )
+    )
+
+    cache = update.Cache([], cache_file_name)
+
+    release = cache["https://github.com/owner/release@refs/tags/v2.4.0"]
+    nightly = cache["https://github.com/owner/nightly@commit-head"]
+    assert release == plugin(
+        name="release",
+        commit="release-commit",
+        has_submodules=False,
+        sha256="sha256-release",
+        version="2.4.0",
+        date=None,
+        last_tag=None,
+        tag="v2.4.0",
+        license="Apache-2.0",
+    )
+    assert nightly == plugin(
+        name="nightly",
+        commit="commit-head",
+        has_submodules=True,
+        sha256="sha256-nightly",
+        version="1.9.0-unstable-2024-05-06",
+        date=None,
+        last_tag="v1.9.0",
+        tag=None,
+        license=None,
+    )
+
+
+def test_prefetch_plugin_uses_real_github_repo_commit_path(
+    monkeypatch: pytest.MonkeyPatch,
+) -> None:
+    head_date = BOUNDARY_DATE
+    repo = update.RepoGitHub("owner", "repo", "")
+    monkeypatch.setattr(repo, "get_latest_tag", Mock(return_value=None))
+    monkeypatch.setattr(repo, "latest_commit", Mock(return_value=("commit-head", head_date)))
+    monkeypatch.setattr(repo, "has_submodules", Mock(return_value=False))
+    monkeypatch.setattr(repo, "prefetch_github", Mock(return_value="sha256-github"))
+    monkeypatch.setattr(repo, "get_license_spdx_id", Mock(return_value="MIT"))
+
+    fetched, redirect = update.prefetch_plugin(
+        update.PluginDesc(repo, update.AUTO_BRANCH, None),
+        cache=FakeCache(),
+    )
+
+    assert redirect is None
+    assert fetched == plugin(
+        name="repo",
+        commit="commit-head",
+        has_submodules=False,
+        sha256="sha256-github",
+        version="0-unstable-2024-05-06",
+        date=head_date,
+        last_tag=None,
+        tag=None,
+        license="MIT",
+    )
+    repo.prefetch_github.assert_called_once_with("commit-head")
+
+
 def test_check_results_rewrites_redirected_plugin_name() -> None:
     old_desc = plugin_desc(FakeRepo(name="old-repo"))
     redirect = FakeRepo(name="new-repo", uri="https://example.com/owner/new-repo")
