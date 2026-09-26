From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] precice-config-visualizer: unstable-2022-02-23 -> 1.1.4
Date: Sat, 26 Sep 2026 08:15:00 +0000
Message-ID: <567086.patch.db47e7430020@nixpkgs.nixlore.dev>
In-Reply-To: <567086@nixpkgs.nixlore.dev>
References: <567086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567086/commits/db47e7430020edbe03ee26e410483bde5cbeb45b
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/precice-config-visualizer/package.nix     | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/precice-config-visualizer/package.nix b/pkgs/by-name/pr/precice-config-visualizer/package.nix
index 8a4d02bbc1fa..9033fce9fae8 100644
--- a/pkgs/by-name/pr/precice-config-visualizer/package.nix
+++ b/pkgs/by-name/pr/precice-config-visualizer/package.nix
@@ -4,23 +4,27 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "config-visualizer";
-  version = "unstable-2022-02-23";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "precice";
     repo = "config-visualizer";
-    rev = "60f2165f25352c8261f370dc4ceb64a8b422d4ec";
-    hash = "sha256-2dnpkec9hN4oAqwu+1WmDJrfeu+JbfqZ6guv3bC4H1c=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IYQwAaWFSoYBsGMclAk+dDedwZqKsVV+/RLHB1xAahY=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-git-versioning
+  ];
 
   dependencies = with python3Packages; [
     lxml
     pydot
+    typing-extensions
   ];
 
   doCheck = false;
@@ -32,4 +36,4 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ Scriptkiddi ];
     mainProgram = "precice-config-visualizer";
   };
-}
+})
