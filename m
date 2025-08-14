From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protontricks: 1.12.1 -> 1.13.0
Date: Thu, 14 Aug 2025 22:43:21 +0000
Message-ID: <433814.patch.dd23ddf827f7@nixpkgs.nixlore.dev>
In-Reply-To: <433814@nixpkgs.nixlore.dev>
References: <433814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433814/commits/dd23ddf827f7065ad59187d7c9f1f61e42ff97d6
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/protontricks/default.nix      | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
index fc209fc9b1bf..0d09dbff1778 100644
--- a/pkgs/tools/package-management/protontricks/default.nix
+++ b/pkgs/tools/package-management/protontricks/default.nix
@@ -7,7 +7,6 @@
   steam-run,
   fetchpatch2,
   setuptools-scm,
-  setuptools,
   vdf,
   pillow,
   winetricks,
@@ -19,14 +18,14 @@
 
 buildPythonApplication rec {
   pname = "protontricks";
-  version = "1.12.1";
-  format = "setuptools";
+  version = "1.13.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matoking";
     repo = "protontricks";
     tag = version;
-    hash = "sha256-xNy7quksnZ6BnZk5Rz9kwwoC4xitmfnSe5Zj6gZO8S4=";
+    hash = "sha256-6z6J31EBXf0FU3fWjjg3dX7OAOiN9Z3ONdKIweJiZBY=";
   };
 
   patches = [
@@ -46,10 +45,9 @@ buildPythonApplication rec {
     })
   ];
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
-    setuptools # implicit dependency, used to find data/icon_placeholder.png
+  dependencies = [
     vdf
     pillow
   ];
