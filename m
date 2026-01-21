From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabextract: fix musl build
Date: Wed, 21 Jan 2026 07:36:00 +0000
Message-ID: <482205.patch.8c62961f4885@nixpkgs.nixlore.dev>
In-Reply-To: <482205@nixpkgs.nixlore.dev>
References: <482205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482205/commits/8c62961f488597bfa99c62475bf6193ddfaffb93
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `pkgsMusl.cabextract`, which previously failed:

> ./getopt.h:136:12: error: conflicting types for ‘getopt’; have ‘int(void)’
>   136 | extern int getopt ();

getopt.h is shipped by glibc.dev, musl.dev, etc.
cabextract is shipping an ancient polyglot that only gets in the way of
the libc headers provided by our stdenv.
---
 pkgs/by-name/ca/cabextract/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cabextract/package.nix b/pkgs/by-name/ca/cabextract/package.nix
index 2cc6c90876ae..5bd12cbcbe91 100644
--- a/pkgs/by-name/ca/cabextract/package.nix
+++ b/pkgs/by-name/ca/cabextract/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-tVRtsRVeTHGP89SyeFc2BPMN1kw8W/1GV80Im4I6OsY=";
   };
 
+  # Remove vendored getopt.h in favor of stdenv's to fix non-gnu builds.
+  postPatch = ''
+    rm getopt.h
+  '';
+
   # Let's assume that fnmatch works for cross-compilation, otherwise it gives an error:
   # undefined reference to `rpl_fnmatch'.
   configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
