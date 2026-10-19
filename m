From: "Damian Shaw" <damian.peter.shaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pythonRuntimeDepsCheckHook: use per-call prerelease policy
Date: Mon, 19 Oct 2026 20:00:04 +0000
Message-ID: <576094.patch.c69fc77d58c3@nixpkgs.nixlore.dev>
In-Reply-To: <576094@nixpkgs.nixlore.dev>
References: <576094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576094/commits/c69fc77d58c3243853d2db67277194ca6dc2c72e
X-GitHub-Login: notatallshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/hooks/python-runtime-deps-check-hook.py          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py b/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py
index 77a6f33d49dd..7c4617d08e5d 100644
--- a/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py
+++ b/pkgs/development/interpreters/python/hooks/python-runtime-deps-check-hook.py
@@ -79,9 +79,9 @@ def test_requirement(requirement: Requirement) -> bool:
         return False
 
     # Allow prereleases, to give to give us some wiggle-room
-    requirement.specifier.prereleases = True
-
-    if requirement.specifier and package.version not in requirement.specifier:
+    if requirement.specifier and not requirement.specifier.contains(
+        package.version, prereleases=True
+    ):
         error(
             f"{package_name}{requirement.specifier} not satisfied by version {package.version}"
         )
