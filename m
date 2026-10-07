From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samurai: 1.2 -> 1.3
Date: Wed, 07 Oct 2026 12:37:24 +0000
Message-ID: <571301.patch.9d4d260d0d67@nixpkgs.nixlore.dev>
In-Reply-To: <571301@nixpkgs.nixlore.dev>
References: <571301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571301/commits/9d4d260d0d675cc441b37a53e664e9c79f540e5d
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samurai/package.nix | 23 ++++-------------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
index ba1e533f2918..72d1c78e3c93 100644
--- a/pkgs/by-name/sa/samurai/package.nix
+++ b/pkgs/by-name/sa/samurai/package.nix
@@ -2,18 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "samurai";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "michaelforney";
     repo = "samurai";
     rev = finalAttrs.version;
-    hash = "sha256-RPY3MFlnSDBZ5LOkdWnMiR/CZIBdqIFo9uLU+SAKPBI=";
+    hash = "sha256-0AKbuoOG1PfH9li57X3FqGVRHlXtcmfweP5zSBks5y8=";
   };
 
   makeFlags = [
@@ -21,22 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
-  patches = [
-    # NULL pointer dereference in writefile() in util.c; remove this at the next
-    # release
-    (fetchpatch {
-      name = "CVE-2021-30218.patch";
-      url = "https://github.com/michaelforney/samurai/commit/e84b6d99c85043fa1ba54851ee500540ec206918.patch";
-      sha256 = "sha256-hyndwj6st4rwOJ35Iu0qL12dR5E6CBvsulvR27PYKMw=";
-    })
-    # NULL pointer dereference in printstatus() in build.c; remove this at the
-    # next release
-    (fetchpatch {
-      name = "CVE-2021-30219.patch";
-      url = "https://github.com/michaelforney/samurai/commit/d2af3bc375e2a77139c3a28d6128c60cd8d08655.patch";
-      sha256 = "sha256-rcdwKjHeq5Oaga9wezdHSg/7ljkynfbnkBc2ciMW5so=";
-    })
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Ninja-compatible build tool written in C";
