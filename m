From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libpqxx: build with gcc14Stdenv to work around double free bug
Date: Sun, 04 Jan 2026 20:22:22 +0000
Message-ID: <476936.patch.6f7acaf79973@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936/commits/6f7acaf7997393160f2cbc7fd21f206a20d7eb3b
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/476278 for more context.
---
 pkgs/by-name/li/libpqxx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index ad7e333c3f25..b13527481bc6 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
   stdenv,
+  gcc14Stdenv,
   fetchFromGitHub,
   libpq,
   python3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+# Work around issue reported in https://github.com/NixOS/nixpkgs/issues/476278.
+# Should be solved when libpqxx 8.x is released.
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "libpqxx";
   version = "7.10.5";
 
