From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: enable strictDeps, enable structuredAttrs
Date: Wed, 09 Dec 2026 22:09:37 +0000
Message-ID: <600051.patch.8ec79ffd589d@nixpkgs.nixlore.dev>
In-Reply-To: <600051@nixpkgs.nixlore.dev>
References: <600051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600051/commits/8ec79ffd589da3ea6a9db1cbe3580dc6c1feeba4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslinux/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index 6d8b5576a88a..c7e330864c6f 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation {
     gnu-efi
   ];
 
+  strictDeps = true;
+
   # Fails very rarely with 'No rule to make target: ...'
   enableParallelBuilding = false;
 
@@ -140,6 +142,8 @@ stdenv.mkDerivation {
 
   passthru.tests.biosCdrom = nixosTests.boot.biosCdrom;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.syslinux.org/";
     description = "Lightweight bootloader";
