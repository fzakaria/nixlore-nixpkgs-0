From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: make getopt available in PATH of wrapper
Date: Mon, 05 Jan 2026 17:09:41 +0000
Message-ID: <477217.patch.f6fdce76a9ff@nixpkgs.nixlore.dev>
In-Reply-To: <477217@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217/commits/f6fdce76a9ff0d47650f0cd3f5cee34701337b3a
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passage/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index eba4a630afa2..290e9630039d 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -5,7 +5,7 @@
   makeBinaryWrapper,
   replaceVars,
   age,
-  getopt,
+  unixtools,
   coreutils,
   findutils,
   gnugrep,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./darwin-getopt-path.patch {
-      inherit getopt;
+      getopt = unixtools.getopt;
     })
     ./set-correct-program-name-for-sleep.patch
   ];
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       age
       coreutils
       findutils
+      unixtools.getopt
       git
       gnugrep
       gnused
