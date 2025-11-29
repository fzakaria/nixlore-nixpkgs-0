From: "Wojciech Nawrocki" <wjnawrocki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] par2cmdline: add updateScript
Date: Sat, 29 Nov 2025 22:25:05 +0000
Message-ID: <466405.patch.f3d5e164fbd3@nixpkgs.nixlore.dev>
In-Reply-To: <466405@nixpkgs.nixlore.dev>
References: <466405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466405/commits/f3d5e164fbd38dfd5d6825440af72a21ccd70dba
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index 170173107e79..41a5d1da5ca2 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -30,4 +31,6 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.all;
   };
+
+  passthru.updateScript = nix-update-script { };
 }
