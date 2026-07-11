From: "god464" <god464@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] astro-language-server: 2.6.10 -> 2.6.11
Date: Sat, 11 Jul 2026 02:21:03 +0000
Message-ID: <540588.patch.0f59238e1f19@nixpkgs.nixlore.dev>
In-Reply-To: <540588@nixpkgs.nixlore.dev>
References: <540588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540588/commits/0f59238e1f19428da0207f12e7fe744aaeae10d2
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/astro-language-server/package.nix      | 28 ++++---------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
index 9f494ff0f702..fd4e8bc99be7 100644
--- a/pkgs/by-name/as/astro-language-server/package.nix
+++ b/pkgs/by-name/as/astro-language-server/package.nix
@@ -2,40 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_11,
-  nodejs-slim_22,
+  pnpm,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
   nix-update-script,
-  fetchpatch2,
 }:
-let
-  # pnpm 11's bundled Node.js 24 has a libuv/kqueue bug on macOS, workaround copied from openclaw package
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
-
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "astro-language-server";
-  version = "2.16.10";
+  version = "2.16.11";
 
   src = fetchFromGitHub {
     owner = "withastro";
     repo = "astro";
     tag = "@astrojs/language-server@${finalAttrs.version}";
-    hash = "sha256-ZzLLGfbY6Rtjzqw+MMCHthvalo3B8lf/qxFJNJ/2LdQ=";
+    hash = "sha256-FbgxlXW87vMionLpN1IRztmq4iPoARsBZ8SO9axEbCc=";
   };
 
-  patches = [
-    # remove on next release
-    (fetchpatch2 {
-      name = "fix-supply-chain-verification-fail.patch";
-      url = "https://github.com/withastro/astro/commit/272ca6173b40cfa37299c27b513f495f386d4009.patch?full_index=1";
-      includes = [ "pnpm-workspace.yaml" ];
-      hash = "sha256-jPYFiyBlIoqpbIcT/hPa+VlF1IX+QCP8CVFQGarzlEs=";
-    })
-  ];
-
   # https://pnpm.io/filtering#--filter-package_name-1
   pnpmWorkspaces = [
     "@astrojs/language-server..."
@@ -48,12 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       pnpmWorkspaces
-      patches
       ;
-    inherit pnpm;
+
     # pnpm 11 stores state in a SQLite binary, fetcherVersion = 4 dumps it to a deterministic SQL text file
     fetcherVersion = 4;
-    hash = "sha256-dqqvN8FMLjEbTtgQRkkURD7clMJ/OL9Mbk6icc4KU60=";
+    hash = "sha256-/GpdKKvldm89LBr0f7zxSkuoawh2j/QL+FPozTlBRVA=";
   };
 
   nativeBuildInputs = [
