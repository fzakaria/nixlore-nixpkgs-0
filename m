From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silicon: fix build with gcc15
Date: Sat, 03 Jan 2026 13:31:30 +0000
Message-ID: <476595.patch.45868792fc58@nixpkgs.nixlore.dev>
In-Reply-To: <476595@nixpkgs.nixlore.dev>
References: <476595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476595/commits/45868792fc58345012d773c3368806ba4b8b5947
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled oniguruma source in `onig_sys` is incompatible with gcc15.
Use the system `oniguruma` library instead of the bundled one to resolve these issues.
---
 pkgs/by-name/si/silicon/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/si/silicon/package.nix b/pkgs/by-name/si/silicon/package.nix
index 1b650c7d5bcf..6118ef2b039b 100644
--- a/pkgs/by-name/si/silicon/package.nix
+++ b/pkgs/by-name/si/silicon/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
+  oniguruma,
   expat,
   freetype,
   libxcb,
@@ -28,12 +29,18 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-MpmGLhg00quz4mYkidLofpcZTVwxbgIThg5v2r4HIfs=";
 
+  # Fix build with gcc15
+  #   regparse.c:588:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *, st_str_end_key *)' [-Wincompatible-pointer-types]
+  #   regparse.c:678:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_callout_name_key *, st_callout_name_key *)' [-Wincompatible-pointer-types]
+  env.RUSTONIG_SYSTEM_LIBONIG = true;
+
   buildInputs = [
     expat
     freetype
     fira-code
     fontconfig
     harfbuzz
+    oniguruma
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libxcb ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
