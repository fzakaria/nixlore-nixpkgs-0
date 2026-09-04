From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rustc: enable strictDeps, enable structuredAttrs for binary derivation
Date: Fri, 04 Sep 2026 13:58:13 +0000
Message-ID: <559899.patch.d1c11f1d55fe@nixpkgs.nixlore.dev>
In-Reply-To: <559899@nixpkgs.nixlore.dev>
References: <559899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559899/commits/d1c11f1d55fe2b487ac94e225c52b47d1ae07901
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 5dc36c54d3fb..f10e9a4ae8c8 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -48,6 +48,8 @@ rec {
     ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) gcc.cc.lib
     ++ lib.optional (!stdenv.hostPlatform.isDarwin) zlib;
 
+    strictDeps = true;
+
     postPatch = ''
       patchShebangs .
     '';
@@ -90,6 +92,8 @@ rec {
 
     setupHooks = ./setup-hook.sh;
 
+    __structuredAttrs = true;
+
     passthru = rec {
       targetPlatformsWithHostTools = [
         # Platforms with host tools from
