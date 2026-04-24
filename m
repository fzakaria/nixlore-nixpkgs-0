From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-shell: add updateScript
Date: Fri, 24 Apr 2026 12:21:56 +0000
Message-ID: <513067.patch.f914d7e32051@nixpkgs.nixlore.dev>
In-Reply-To: <513067@nixpkgs.nixlore.dev>
References: <513067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513067/commits/f914d7e320518c8d7ec6f1bc79035ca605c76c63
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-shell/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-shell/package.nix b/pkgs/by-name/ni/nixos-shell/package.nix
index 9d42bb2b05d0..aedd88179e0b 100644
--- a/pkgs/by-name/ni/nixos-shell/package.nix
+++ b/pkgs/by-name/ni/nixos-shell/package.nix
@@ -5,6 +5,7 @@
   jq,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Spawns lightweight nixos vms in a shell";
     inherit (finalAttrs.src.meta) homepage;
