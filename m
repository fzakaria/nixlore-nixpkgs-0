From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augeas: fixed darwin builds
Date: Sun, 01 Mar 2026 02:52:57 +0000
Message-ID: <495405.patch.90df27cbc73e@nixpkgs.nixlore.dev>
In-Reply-To: <495405@nixpkgs.nixlore.dev>
References: <495405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495405/commits/90df27cbc73e71d05fb02febcec76b3eb6257a8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ce87c045c26e3939f7c870c350a3ebeaf46edec)
---
 pkgs/by-name/au/augeas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/augeas/package.nix b/pkgs/by-name/au/augeas/package.nix
index ddf84c05ccf5..56b110920ea0 100644
--- a/pkgs/by-name/au/augeas/package.nix
+++ b/pkgs/by-name/au/augeas/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     ./bootstrap --gnulib-srcdir=.gnulib
   '';
 
+  configureFlags = lib.optionals stdenv.buildPlatform.isDarwin [ "--disable-gnulib-tests" ];
   nativeBuildInputs = [
     autoreconfHook
     bison
