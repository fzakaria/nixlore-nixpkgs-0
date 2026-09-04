From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rustc: enable strictDeps
Date: Fri, 04 Sep 2026 13:58:17 +0000
Message-ID: <559899.patch.4cbf08b93791@nixpkgs.nixlore.dev>
In-Reply-To: <559899@nixpkgs.nixlore.dev>
References: <559899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559899/commits/4cbf08b937916fc36793d080f5f318a868aa086c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index f5c09e0740ba..ba1166e2dd60 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -411,6 +411,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional (!withBundledLLVM) llvmShared.lib
   ++ optional (useLLVM && !withBundledLLVM) llvmPackages.libunwind;
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "man"
