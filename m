From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixpkgs-plugin-update: avoid duplicate submodule checks
Date: Tue, 19 May 2026 16:36:09 +0000
Message-ID: <521998.patch.5a88a05f90e5@nixpkgs.nixlore.dev>
In-Reply-To: <521998@nixpkgs.nixlore.dev>
References: <521998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521998/commits/5a88a05f90e5a6469669833c46e5a325b0dc3575
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixpkgs_plugin_update/__init__.py     |  13 +-
 .../nixpkgs-plugin-update/tests/helpers.py    |  57 ++++
 .../tests/test_targets.py                     | 258 ++++++++++++++++--
 3 files changed, 293 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index a42ba867ee2c..6afe8aed52e3 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -237,7 +237,7 @@ class Repo:
         loaded = json.loads(data)
         return loaded
 
-    def prefetch(self, ref: str) -> str:
+    def prefetch(self, ref: str, has_submodules: bool | None = None) -> str:
         log.info("Prefetching %s", self.uri)
         loaded = self._prefetch(ref)
         return loaded["sha256"]
@@ -459,8 +459,11 @@ class RepoGitHub(Repo):
             new_repo = RepoGitHub(owner=new_owner, repo=new_name, branch=self._branch)
             self.redirect = new_repo
 
-    def prefetch(self, commit: str) -> str:
-        if self.has_submodules():
+    def prefetch(self, commit: str, has_submodules: bool | None = None) -> str:
+        if has_submodules is None:
+            has_submodules = self.has_submodules()
+
+        if has_submodules:
             sha256 = super().prefetch(commit)
         else:
             sha256 = self.prefetch_github(commit)
@@ -1208,9 +1211,9 @@ def prefetch_plugin(
     has_submodules = p.repo.has_submodules()
     log.debug(f"prefetch {p.name}")
     sha256 = (
-        p.repo.prefetch(f"{GIT_TAGS_PREFIX}{source_tag}")
+        p.repo.prefetch(f"{GIT_TAGS_PREFIX}{source_tag}", has_submodules=has_submodules)
         if source_tag
-        else p.repo.prefetch(commit)
+        else p.repo.prefetch(commit, has_submodules=has_submodules)
     )
     license_spdx_id = (
         current_plugin.license
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/helpers.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/helpers.py
index 4eaad9113444..3e5f1afd3075 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/helpers.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/helpers.py
@@ -1,11 +1,16 @@
 import io
 import json
+from collections.abc import Sequence
 from datetime import datetime
 
+import urllib.request
+
 import nixpkgs_plugin_update as update
 
 
 GITHUB_REPO_URL = "https://github.com/owner/repo"
+GITHUB_LICENSE_URL = "https://api.github.com/repos/owner/repo/license"
+GITHUB_TAGS_ATOM_URL = f"{GITHUB_REPO_URL}/tags.atom"
 
 
 class JsonResponse(io.BytesIO):
@@ -36,6 +41,37 @@ class BinaryResponse(io.BytesIO):
     def geturl(self) -> str:
         return self.url
 
+
+def atom_feed(*tags: str) -> bytes:
+    entries = "\n".join(
+        f'      <entry><link href="{GITHUB_REPO_URL}/releases/tag/{tag}" /></entry>'
+        for tag in tags
+    )
+    return f"""<?xml version="1.0" encoding="utf-8"?>
+    <feed xmlns="http://www.w3.org/2005/Atom">
+{entries}
+    </feed>
+    """.encode()
+
+
+def git_ls_remote_tags(*tags: str) -> bytes:
+    return "".join(
+        f"{index:040x}\trefs/tags/{tag}\n" for index, tag in enumerate(tags)
+    ).encode()
+
+
+def graphql_tags(*tags: str) -> dict[str, object]:
+    return {
+        "data": {
+            "repository": {
+                "refs": {
+                    "nodes": [{"name": tag} for tag in tags],
+                },
+            },
+        },
+    }
+
+
 class FakeRepo:
     def __init__(
         self,
@@ -115,6 +151,27 @@ class FakeCache:
     def __bool__(self) -> bool:
         return True
 
+
+class BoundaryRecorder:
+    def __init__(self) -> None:
+        self.calls: list[tuple[str, object, object]] = []
+
+    def record_urlopen(
+        self,
+        request: urllib.request.Request,
+        timeout: int,
+    ) -> None:
+        headers = dict(request.header_items())
+        self.calls.append(
+            ("urlopen", request.full_url, {"timeout": timeout, **headers})
+        )
+
+    def record_check_output(
+        self, cmd: Sequence[str], kwargs: dict[str, object]
+    ) -> None:
+        self.calls.append(("check_output", tuple(cmd), dict(kwargs)))
+
+
 def plugin_desc(repo: FakeRepo, branch: str = update.AUTO_BRANCH) -> update.PluginDesc:
     return update.PluginDesc(repo=repo, branch=branch, alias=None)
 
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
index 73cc30dacec4..876b7d49fcf3 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_targets.py
@@ -1,4 +1,5 @@
 import json
+import urllib.error
 from datetime import datetime, timezone
 from pathlib import Path
 from unittest.mock import Mock
@@ -6,12 +7,27 @@ from unittest.mock import Mock
 import pytest
 
 import nixpkgs_plugin_update as update
-from helpers import FakeCache, FakeRepo, plugin, plugin_desc
+from helpers import (
+    BinaryResponse,
+    BoundaryRecorder,
+    FakeCache,
+    FakeRepo,
+    GITHUB_LICENSE_URL,
+    GITHUB_REPO_URL,
+    GITHUB_TAGS_ATOM_URL,
+    JsonResponse,
+    atom_feed,
+    plugin,
+    plugin_desc,
+)
 
 
 RELEASE_DATE = datetime(2024, 1, 15, tzinfo=timezone.utc)
 HEAD_DATE = datetime(2024, 2, 1, tzinfo=timezone.utc)
 BOUNDARY_DATE = datetime(2024, 5, 6, tzinfo=timezone.utc)
+GITHUB_REPO_GIT_URL = f"{GITHUB_REPO_URL}/"
+GITHUB_SUBMODULES_URL = f"{GITHUB_REPO_URL}/blob/HEAD/.gitmodules"
+GITHUB_TAG_TREE_URL = f"{GITHUB_REPO_URL}/tree/refs%2Ftags%2Fv1.2.3"
 
 
 def tag_ref(tag: str) -> str:
@@ -240,8 +256,10 @@ def test_cache_hit_fetches_license_once_when_cache_and_current_plugin_lack_it()
 
 
 def test_prefetch_plugin_reuses_current_license_before_fetching_license() -> None:
-    head_date = datetime(2024, 2, 1, tzinfo=timezone.utc)
-    repo = FakeRepo(latest_commit=("commit-head", head_date))
+    head_date = HEAD_DATE
+    repo = FakeRepo(
+        latest_commit=("commit-head", head_date),
+    )
     current = plugin(license="Apache-2.0")
 
     fetched, _redirect = update.prefetch_plugin(
@@ -249,12 +267,8 @@ def test_prefetch_plugin_reuses_current_license_before_fetching_license() -> Non
     )
 
     assert fetched.license == "Apache-2.0"
+    assert repo.prefetch_call_details == [("commit-head", False)]
     assert repo.license_calls == 0
-    assert repo.prefetch_calls == ["commit-head"]
-    assert repo.prefetch_call_details == [("commit-head", None)]
-    assert repo.get_latest_tag_calls == 1
-    assert repo.latest_commit_calls == 1
-    assert repo.has_submodules_calls == 1
 
 
 def test_prefetch_plugin_cache_miss_fetches_selected_tag_ref() -> None:
@@ -274,7 +288,7 @@ def test_prefetch_plugin_cache_miss_fetches_selected_tag_ref() -> None:
     assert fetched.has_submodules is True
     assert fetched.sha256 == "sha256-prefetched"
     assert fetched.license == "Apache-2.0"
-    assert repo.prefetch_call_details == [(tag_ref("v1.1.0"), None)]
+    assert repo.prefetch_call_details == [(tag_ref("v1.1.0"), True)]
     assert repo.license_calls == 1
 
 
@@ -291,10 +305,7 @@ def test_prefetch_stores_fetched_plugin_in_cache() -> None:
     assert redirect is None
     assert result.license == "MIT"
     assert cache[update.target_cache_key(repo.uri, "commit-head", None)] is result
-    assert repo.get_latest_tag_calls == 1
-    assert repo.latest_commit_calls == 1
-    assert repo.has_submodules_calls == 1
-    assert repo.prefetch_call_details == [("commit-head", None)]
+    assert repo.prefetch_call_details == [("commit-head", False)]
     assert repo.license_calls == 1
 
 
@@ -319,10 +330,8 @@ def test_prefetch_uses_current_plugin_metadata_and_real_cache(
     assert result.version == "0-unstable-2024-02-01"
     assert result.license == "Apache-2.0"
     assert cache[update.target_cache_key(repo.uri, "commit-head", None)] is result
-    assert repo.get_latest_tag_calls == 1
-    assert repo.latest_commit_calls == 1
-    assert repo.has_submodules_calls == 1
-    assert repo.prefetch_call_details == [("commit-head", None)]
+    assert repo.prefetch_call_details == [("commit-head", False)]
+    assert repo.license_calls == 0
 
 
 def test_get_update_counts_prefetches_and_stores_cache_once(
@@ -548,16 +557,98 @@ def test_cache_load_reads_realistic_tag_and_commit_entries(
     )
 
 
-def test_prefetch_plugin_uses_real_github_repo_commit_path(
+@pytest.mark.parametrize(
+    (
+        "has_submodules",
+        "license_spdx_id",
+        "expected_sha256",
+        "expected_prefetch_cmd",
+    ),
+    [
+        (
+            False,
+            "MIT",
+            "sha256-github",
+            (
+                "nix-prefetch-github",
+                "owner",
+                "repo",
+                "--rev",
+                tag_ref("v1.2.3"),
+                "--json",
+            ),
+        ),
+        (
+            True,
+            "Apache-2.0",
+            "sha256-git",
+            (
+                "nix-prefetch-git",
+                "--quiet",
+                "--fetch-submodules",
+                GITHUB_REPO_GIT_URL,
+                tag_ref("v1.2.3"),
+            ),
+        ),
+    ],
+)
+def test_prefetch_plugin_real_github_cache_miss_counts_boundary_calls(
     monkeypatch: pytest.MonkeyPatch,
+    has_submodules: bool,
+    license_spdx_id: str,
+    expected_sha256: str,
+    expected_prefetch_cmd: tuple[str, ...],
 ) -> None:
-    head_date = BOUNDARY_DATE
     repo = update.RepoGitHub("owner", "repo", "")
-    monkeypatch.setattr(repo, "get_latest_tag", Mock(return_value=None))
-    monkeypatch.setattr(repo, "latest_commit", Mock(return_value=("commit-head", head_date)))
-    monkeypatch.setattr(repo, "has_submodules", Mock(return_value=False))
-    monkeypatch.setattr(repo, "prefetch_github", Mock(return_value="sha256-github"))
-    monkeypatch.setattr(repo, "get_license_spdx_id", Mock(return_value="MIT"))
+    repo.token = ""
+    recorder = BoundaryRecorder()
+
+    def fake_urlopen(request, timeout: int):  # type: ignore[no-untyped-def]
+        recorder.record_urlopen(request, timeout)
+        assert timeout == 10
+        if request.full_url == GITHUB_TAGS_ATOM_URL:
+            return BinaryResponse(atom_feed("v1.2.3"), request.full_url)
+        if request.full_url == GITHUB_TAG_TREE_URL:
+            return BinaryResponse(url=request.full_url)
+        if request.full_url == GITHUB_SUBMODULES_URL:
+            if not has_submodules:
+                raise urllib.error.HTTPError(request.full_url, 404, "", {}, None)
+            return BinaryResponse(url=request.full_url)
+        if request.full_url == GITHUB_LICENSE_URL:
+            return JsonResponse({"license": {"spdx_id": license_spdx_id}})
+        raise AssertionError(f"unexpected request: {request.full_url}")
+
+    def fake_check_output(cmd, **kwargs):  # type: ignore[no-untyped-def]
+        recorder.record_check_output(cmd, kwargs)
+        if tuple(cmd) == (
+            "nix-prefetch-git",
+            "--quiet",
+            GITHUB_REPO_GIT_URL,
+            tag_ref("v1.2.3"),
+        ):
+            assert kwargs == {}
+            return json.dumps(
+                {
+                    "rev": "release-commit",
+                    "date": "2024-05-06T00:00:00+0000",
+                    "sha256": "sha256-resolve-only",
+                }
+            ).encode()
+        if tuple(cmd) == expected_prefetch_cmd:
+            assert kwargs == {}
+            if has_submodules:
+                return json.dumps(
+                    {
+                        "rev": "release-commit",
+                        "date": "2024-05-06T00:00:00+0000",
+                        "sha256": expected_sha256,
+                    }
+                ).encode()
+            return json.dumps({"hash": expected_sha256}).encode()
+        raise AssertionError(f"unexpected subprocess call: {cmd!r}")
+
+    monkeypatch.setattr(update.urllib.request, "urlopen", fake_urlopen)
+    monkeypatch.setattr(update.subprocess, "check_output", fake_check_output)
 
     fetched, redirect = update.prefetch_plugin(
         update.PluginDesc(repo, update.AUTO_BRANCH, None),
@@ -567,16 +658,123 @@ def test_prefetch_plugin_uses_real_github_repo_commit_path(
     assert redirect is None
     assert fetched == plugin(
         name="repo",
-        commit="commit-head",
+        commit="release-commit",
+        has_submodules=has_submodules,
+        sha256=expected_sha256,
+        version="1.2.3",
+        date=BOUNDARY_DATE,
+        last_tag="v1.2.3",
+        tag="v1.2.3",
+        license=license_spdx_id,
+    )
+    urlopen_calls = [call for call in recorder.calls if call[0] == "urlopen"]
+    check_output_calls = [call for call in recorder.calls if call[0] == "check_output"]
+    resolve_cmd = (
+        "nix-prefetch-git",
+        "--quiet",
+        GITHUB_REPO_GIT_URL,
+        tag_ref("v1.2.3"),
+    )
+
+    assert urlopen_calls.count(("urlopen", GITHUB_TAGS_ATOM_URL, {"timeout": 10})) == 1
+    assert urlopen_calls.count(("urlopen", GITHUB_TAG_TREE_URL, {"timeout": 10})) == 1
+    assert (
+        urlopen_calls.count(("urlopen", GITHUB_SUBMODULES_URL, {"timeout": 10})) == 1
+    )
+    assert urlopen_calls.count(("urlopen", GITHUB_LICENSE_URL, {"timeout": 10})) == 1
+    assert check_output_calls == [
+        ("check_output", resolve_cmd, {}),
+        ("check_output", expected_prefetch_cmd, {}),
+    ]
+
+
+@pytest.mark.parametrize(
+    (
+        "latest_tag",
+        "resolved",
+        "expected_commit",
+        "expected_version",
+        "expected_tag",
+        "expected_prefetch_ref",
+    ),
+    [
+        (
+            None,
+            None,
+            "commit-head",
+            "0-unstable-2024-05-06",
+            None,
+            "commit-head",
+        ),
+        (
+            "v1.2.3",
+            ("release-commit", BOUNDARY_DATE),
+            "release-commit",
+            "1.2.3",
+            "v1.2.3",
+            tag_ref("v1.2.3"),
+        ),
+    ],
+)
+def test_prefetch_plugin_uses_real_github_repo_path_without_duplicate_submodule_check(
+    monkeypatch: pytest.MonkeyPatch,
+    latest_tag: str | None,
+    resolved: tuple[str, datetime] | None,
+    expected_commit: str,
+    expected_version: str,
+    expected_tag: str | None,
+    expected_prefetch_ref: str,
+) -> None:
+    repo = update.RepoGitHub("owner", "repo", "")
+    get_latest_tag = Mock(
+        return_value=latest_tag
+    )
+    latest_commit = Mock(side_effect=AssertionError("unexpected latest_commit"))
+    if latest_tag is None:
+        latest_commit = Mock(return_value=("commit-head", BOUNDARY_DATE))
+    resolve_ref = Mock(
+        return_value=resolved
+    )
+    has_submodules = Mock(return_value=False)
+    prefetch_github = Mock(return_value="sha256-github")
+    base_prefetch = Mock(side_effect=AssertionError("unexpected git prefetch"))
+    get_license_spdx_id = Mock(return_value="MIT")
+    monkeypatch.setattr(repo, "get_latest_tag", get_latest_tag)
+    monkeypatch.setattr(repo, "latest_commit", latest_commit)
+    monkeypatch.setattr(repo, "resolve_ref", resolve_ref)
+    monkeypatch.setattr(repo, "has_submodules", has_submodules)
+    monkeypatch.setattr(repo, "prefetch_github", prefetch_github)
+    monkeypatch.setattr(update.Repo, "prefetch", base_prefetch)
+    monkeypatch.setattr(repo, "get_license_spdx_id", get_license_spdx_id)
+
+    fetched, redirect = update.prefetch_plugin(
+        update.PluginDesc(repo, update.AUTO_BRANCH, None),
+        cache=FakeCache(),
+    )
+
+    assert redirect is None
+    assert fetched == plugin(
+        name="repo",
+        commit=expected_commit,
         has_submodules=False,
         sha256="sha256-github",
-        version="0-unstable-2024-05-06",
-        date=head_date,
-        last_tag=None,
-        tag=None,
+        version=expected_version,
+        date=BOUNDARY_DATE,
+        last_tag=latest_tag,
+        tag=expected_tag,
         license="MIT",
     )
-    repo.prefetch_github.assert_called_once_with("commit-head")
+    get_latest_tag.assert_called_once_with()
+    if latest_tag is None:
+        latest_commit.assert_called_once_with()
+        resolve_ref.assert_not_called()
+    else:
+        latest_commit.assert_not_called()
+        resolve_ref.assert_called_once_with(tag_ref("v1.2.3"))
+    has_submodules.assert_called_once_with()
+    prefetch_github.assert_called_once_with(expected_prefetch_ref)
+    base_prefetch.assert_not_called()
+    get_license_spdx_id.assert_called_once_with()
 
 
 def test_check_results_rewrites_redirected_plugin_name() -> None:
