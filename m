From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zeal:_0.8.1_=E2=86=92_0.9.1?=
Date: Tue, 28 Jul 2026 20:25:47 +0000
Message-ID: <546816.patch.11c91f766d75@nixpkgs.nixlore.dev>
In-Reply-To: <546816@nixpkgs.nixlore.dev>
References: <546816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546816/commits/11c91f766d753064f1c753bc1a5e5b8d2b1cc2e1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeal/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index c9fa500f14bd..7ea743e84489 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -11,29 +11,18 @@
   libpthread-stubs,
   libxcb-keysyms,
   qt6,
-  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zeal";
-  version = "0.8.1";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "zealdocs";
     repo = "zeal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FGg89bluN2IJJtkjwPa6dC83CBLdOr+LW5ArUKp4awk=";
+    hash = "sha256-UvgvPeBShlBCTKbTNz3LbV2hUOGov6a66D/Cpe2I12s=";
   };
 
-  patches = [
-    # https://github.com/zealdocs/zeal/issues/1813
-    # Can likely remove with 0.9
-    (fetchpatch {
-      name = "fix-activateShortcut-protected.patch";
-      url = "https://github.com/zealdocs/zeal/commit/f3714111ecad65ddedde43fc7c4f8c5bd240ff64.patch";
-      hash = "sha256-DKTvanO14NRFhiHayJIWXWO7gQSRyjCQ1XFAiEN86XI=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
