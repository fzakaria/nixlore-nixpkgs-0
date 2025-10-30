From: "Leon Erd" <leon.erd@zollsoft.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoraise: add custom compile flags
Date: Thu, 30 Oct 2025 22:00:25 +0000
Message-ID: <457103.patch.816d1fb436ba@nixpkgs.nixlore.dev>
In-Reply-To: <457103@nixpkgs.nixlore.dev>
References: <457103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457103/commits/816d1fb436ba4f71eda155bdd352d560e00f4219
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoraise/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 769543e4e567..d06ce96ae87c 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -3,6 +3,10 @@
   stdenv,
   fetchFromGitHub,
   apple-sdk,
+
+  enableExperimentalFocusFirst ? false,
+  enableOldActivationMethod ? false,
+  enableAlternativeTaskSwitcher ? false,
 }:
 stdenv.mkDerivation rec {
   pname = "autoraise";
@@ -21,7 +25,11 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     runHook preBuild
-    $CXX -std=c++03 -fobjc-arc -D"NS_FORMAT_ARGUMENT(A)=" -D"SKYLIGHT_AVAILABLE=1" -o AutoRaise AutoRaise.mm -framework AppKit -framework SkyLight
+    $CXX -std=c++03 -fobjc-arc -D"NS_FORMAT_ARGUMENT(A)=" -D"SKYLIGHT_AVAILABLE=1" \
+      ${lib.optionalString enableExperimentalFocusFirst "-DEXPERIMENTAL_FOCUS_FIRST"} \
+      ${lib.optionalString enableOldActivationMethod "-DOLD_ACTIVATION_METHOD"} \
+      ${lib.optionalString enableAlternativeTaskSwitcher "-DALTERNATIVE_TASK_SWITCHER"} \
+      -o AutoRaise AutoRaise.mm -framework AppKit -framework SkyLight
     bash create-app-bundle.sh
     runHook postBuild
   '';
