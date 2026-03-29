From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isso: 0.13.0 -> 0.14.0
Date: Sun, 29 Mar 2026 18:54:17 +0000
Message-ID: <504778.patch.d7d4f5d0262e@nixpkgs.nixlore.dev>
In-Reply-To: <504778@nixpkgs.nixlore.dev>
References: <504778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504778/commits/d7d4f5d0262e35f4ce402e18ee9b492c08b5f4d0
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/isso-comments/isso/releases/tag/0.14.0

* Added mistune to the propagatedBuildInputs as mentioned in the release
  notes.
* Added setuptools and gevent to the propagatedBuildInputs to fix
  #504730

Closes #504730
Closes #436037

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/is/isso/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
index cd8486a3de53..e118d68ce832 100644
--- a/pkgs/by-name/is/isso/package.nix
+++ b/pkgs/by-name/is/isso/package.nix
@@ -10,19 +10,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "isso";
-  version = "0.13.0";
+  version = "0.14.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "posativ";
     repo = "isso";
     tag = finalAttrs.version;
-    hash = "sha256-kZNf7Rlb1DZtQe4dK1B283OkzQQcCX+pbvZzfL65gsA=";
+    hash = "sha256-8kXqqiMXxF0wCJ+AzYT8j0rjuhlXO3F6UJbump672b4=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-RBpuhFI0hdi8bB48Pks9Ac/UdcQ/DJw+WFnNj5f7IYE=";
+    hash = "sha256-e3r5iZLmXlf5YBPGgeNBDkdgfbNcIZIXbRLyyoyJiTU=";
   };
 
   outputs = [
@@ -37,13 +37,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   propagatedBuildInputs = with python3Packages; [
+    bleach
+    flask-caching
+    gevent
+    html5lib
     itsdangerous
     jinja2
     misaka
-    html5lib
+    mistune
+    setuptools
     werkzeug
-    bleach
-    flask-caching
   ];
 
   nativeBuildInputs = [
