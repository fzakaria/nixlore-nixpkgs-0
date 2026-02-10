From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasilibc: fix override of fetchgit
Date: Tue, 10 Feb 2026 19:48:17 +0000
Message-ID: <489186.patch.5d8e34d55cc3@nixpkgs.nixlore.dev>
In-Reply-To: <489186@nixpkgs.nixlore.dev>
References: <489186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489186/commits/5d8e34d55cc37b93117e92f189078047f2241c8f
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasilibc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 884de0d7ed7b..6ff5f977eb05 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -1,6 +1,6 @@
 {
   stdenvNoLibc,
-  fetchFromGitHub,
+  buildPackages,
   lib,
   firefox-unwrapped,
   firefox-esr-unwrapped,
@@ -11,7 +11,10 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "wasilibc";
   version = "27";
 
-  src = fetchFromGitHub {
+  # following evaluation leads to an infinte recursion, if fetchFromGutHub
+  # is used instead of buildPackages.fetchFromGitHub:
+  # nix eval --impure --expr '(import ./. { overlays = [ (_: prev: { fetchgit = prev.fetchgit.override { cacert = prev.hello; }; }) ]; }).pkgs.firefox'
+  src = buildPackages.fetchFromGitHub {
     owner = "WebAssembly";
     repo = "wasi-libc";
     tag = "wasi-sdk-${finalAttrs.version}";
