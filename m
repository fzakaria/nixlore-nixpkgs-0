From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: mark broken on x86_64-darwin
Date: Mon, 02 Feb 2026 02:55:38 +0000
Message-ID: <486138.patch.14d963ec62e3@nixpkgs.nixlore.dev>
In-Reply-To: <486138@nixpkgs.nixlore.dev>
References: <486138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486138/commits/14d963ec62e31f20de390781ac8613ee53cda027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This job has been broken since 2025-09.
---
 pkgs/development/compilers/sbcl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 9b9012100daf..8e487dc37416 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -316,6 +316,8 @@ stdenv.mkDerivation (self: {
   __darwinAllowLocalNetworking = true;
 
   meta = {
+    # Broken since 2025-09-05 https://hydra.nixos.org/job/nixpkgs/staging-next/sbcl.x86_64-darwin
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
     description = "Common Lisp compiler";
     homepage = "https://sbcl.org";
     license = lib.licenses.publicDomain; # and FreeBSD
