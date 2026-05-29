From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] doc/python: unittestCheckHook: document existing attributes
Date: Fri, 29 May 2026 05:29:06 +0000
Message-ID: <525430.patch.63b98f9f406f@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/63b98f9f406f2ac66ee997ec5eaf2b5edeb9ec7b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document
* dontUseUnittestCheck
* dontUsePytestDiscover
* unittestFlags.
---
 doc/languages-frameworks/python.section.md | 16 ++++++++++++++++
 doc/release-notes/rl-2611.section.md       |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index eddaa56ccb41..ead226661fc1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1631,6 +1631,22 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 }
 ```
 
+`unittestCheckHook` recognizes the following attributes:
+
+`dontUseUnittestCheck` (boolean, default to `false`)
+
+: Whether to opt out the default `unittestCheckPhase` execution.
+
+`dontUseUnittestDiscover` (boolean, default to `false`)
+
+: Whether to opt out the `unittest`'s test file discovery feature, i.e., invoke `python3 -m unittest path1 [path2 ...]` instead of `python3 -m unittest discover`.
+
+  Default to `false` as most projects uses `pytest discover`.
+
+`unittestFlags` (list, default to `[ ]`)
+
+: Additional flags to append to the `python3 -m unittest` command.
+
 `pytest` supports test cases defined for `unittest`, making it possible to use `pytestCheckHook` instead of `unittestCheckHook` for additional features such as fine-grained test selection, but with the following caveats:
 - There are subtle difference between the behaviour of `pytest` and `unittest`.
   For example, the default filename pattern for `unittest` is `test*.py`, while `pytest` defaults to `test_*.py` or `*_test.py`.
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index abb4eda40ee2..4f84ab38b9ad 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -387,6 +387,8 @@
 
 - `quassel` (and by extension `quasselClient` and `quasselDaemon`) have been updated to the Qt6/KF6 migration branch.
 
+- `python3Packages.unittestCheckHook` recognises a new attribute  `dontUseUnittestDiscover` to opt out unittest's test file discovery.
+
 - `nextcloud35`: Added for the Nextcloud 35 major release.
 
   See https://nextcloud.com/blog/nextcloud-hub26-summer/ for more details on the new major version.
