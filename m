From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud-desktop: fix client startup
Date: Sun, 26 Oct 2025 21:21:07 +0000
Message-ID: <456008.patch.b9c22a91106e@nixpkgs.nixlore.dev>
In-Reply-To: <456008@nixpkgs.nixlore.dev>
References: <456008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456008/commits/b9c22a91106e84e5cd3839107ce9dc519eb9f6b6
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud-desktop/package.nix | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
index 208765ebc128..64bef0d25e2b 100644
--- a/pkgs/by-name/op/opencloud-desktop/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -3,6 +3,7 @@
   cmake,
   kdePackages,
   fetchFromGitHub,
+  fetchFromGitLab,
   libre-graph-api-cpp-qt-client,
   kdsingleapplication,
   nix-update-script,
@@ -10,6 +11,25 @@
   versionCheckHook,
   stdenv,
 }:
+let
+  # See issue https://github.com/NixOS/nixpkgs/issues/455981
+  # It was spotted upstream that ecm 6.19.0 caused this issue
+  # Therefore we pin ecm 6.18.0 which makes opencloud function correctly
+  ecm618 = kdePackages.extra-cmake-modules.overrideAttrs (
+    finalAttrs: prevAttrs: {
+      version = "6.18.0";
+      src = fetchFromGitLab {
+        domain = "invent.kde.org";
+        owner = "frameworks";
+        repo = "extra-cmake-modules";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-hpqczRaV32yyXXRWxR30tOBEUNWDkeSzVrv0SHMrz1Y=";
+      };
+      patches = [ ];
+    }
+  );
+
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencloud-desktop";
   version = "2.0.0";
@@ -21,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    kdePackages.extra-cmake-modules
+    ecm618
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qttools
