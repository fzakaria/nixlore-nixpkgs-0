From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendkim: 2.11.0-Beta2 -> 2.11.0-Beta2-unstable-2026-07-23
Date: Sun, 14 Jun 2026 08:49:08 +0000
Message-ID: <531592.patch.eb43ba5773a4@nixpkgs.nixlore.dev>
In-Reply-To: <531592@nixpkgs.nixlore.dev>
References: <531592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531592/commits/eb43ba5773a4b1bbd8ad64febd7a6def2d28a9b2
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendkim/package.nix | 30 ++++------------------------
 1 file changed, 4 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
index d33ebb0afe04..c938fb3ac0f6 100644
--- a/pkgs/by-name/op/opendkim/package.nix
+++ b/pkgs/by-name/op/opendkim/package.nix
@@ -16,37 +16,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opendkim";
-  version = "2.11.0-Beta2";
+  version = "2.11.0-Beta2-unstable-2026-07-23";
 
   src = fetchFromGitHub {
     owner = "trusteddomainproject";
     repo = "OpenDKIM";
-    tag = "rel-opendkim-${lib.replaceString "." "-" finalAttrs.version}";
-    hash = "sha256-/IqWB0s39t8BeqpRIa8MZn4HgXlIMuU2UbYbpZGNo1s=";
+    rev = "f657232346050735fe1d046541c3adb22e024689";
+    hash = "sha256-PQRJomCdX6E9FhCbRTr79uY7t8g5l4k4jqbXOSL16RA=";
   };
 
-  # TODO: remove when is merge
-  patches = [
-    (fetchpatch {
-      # https://github.com/trusteddomainproject/OpenDKIM/pull/288
-      name = "CVE-2020-35766.patch";
-      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/520338d25af68cf263b97ba63037e3f5856a10da.patch";
-      hash = "sha256-O4a4boa67tj0nqxee6V+u7rd3l3RGaiWE+Mu0ib4DWE=";
-    })
-    (fetchpatch {
-      # https://github.com/trusteddomainproject/OpenDKIM/pull/287
-      name = "CVE-2022-48521.patch";
-      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/e67c33e1a08cca793470e6a6ff44082f73f6d222.patch";
-      hash = "sha256-QtxiRM+/NDlQhfGB8XNX1M1PtQyXXarawoF+8pTTMVo=";
-    })
-    (fetchpatch {
-      # https://github.com/trusteddomainproject/OpenDKIM/pull/261
-      name = "fix-old-style-dkimf_base64_encode_file.patch";
-      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/3f0aa0a31c11b9924f826708535071b68c22b731.patch";
-      hash = "sha256-nQCBGef2kjs9ZyHwPreNPQYW6jBOBTDhVq9RyeGSN/Y=";
-    })
-  ];
-
   configureFlags = [
     "--with-milter=${libmilter}"
     "ac_cv_func_malloc_0_nonnull=yes"
@@ -75,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
-      "--version=unstable"
+      "--version=branch=develop"
       "--version-regex=rel-opendkim-(\\d+)-(\\d+)-(.*)"
     ];
   };
