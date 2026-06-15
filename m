From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: `strictDeps` & `enableParallelBuilding`
Date: Mon, 15 Jun 2026 00:22:11 +0000
Message-ID: <531824.patch.388307bf8869@nixpkgs.nixlore.dev>
In-Reply-To: <531824@nixpkgs.nixlore.dev>
References: <531824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531824/commits/388307bf8869a2600d6e3cc1162d4c34d815d750
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 3a9966200bf7..6bc565738500 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -3,7 +3,6 @@
   lib,
   stdenv,
   fetchurl,
-  nixos,
   testers,
   versionCheckHook,
   hello,
@@ -16,6 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.12.3";
 
   __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
 
   src = fetchurl {
     url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";
