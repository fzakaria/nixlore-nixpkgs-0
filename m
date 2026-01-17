From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor-bin-utils: enable strictDeps
Date: Sat, 17 Jan 2026 10:26:30 +0000
Message-ID: <480975.patch.7d250552f455@nixpkgs.nixlore.dev>
In-Reply-To: <480975@nixpkgs.nixlore.dev>
References: <480975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480975/commits/7d250552f4559c1058d9aff2310de9a1c5393259
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl is needed at build time, for podchecker. the parent package,
pkgs/by-name/li/libapparmor/package.nix, does this same thing.
---
 pkgs/by-name/ap/apparmor-bin-utils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apparmor-bin-utils/package.nix b/pkgs/by-name/ap/apparmor-bin-utils/package.nix
index 5c4c555abcf4..657a42e40db4 100644
--- a/pkgs/by-name/ap/apparmor-bin-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-bin-utils/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     pkg-config
     libapparmor
+    perl
     which
   ];
 
@@ -47,6 +48,8 @@ stdenv.mkDerivation {
     "SBINDIR=$(out)/bin"
   ];
 
+  strictDeps = true;
+
   meta = libapparmor.meta // {
     description = "Mandatory access control system - binary user-land utilities";
   };
