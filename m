From: "Dmytro Onypko" <vaporif@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] anchor: 0.31.1 -> 0.32.1
Date: Sun, 23 Nov 2025 17:09:34 +0000
Message-ID: <464324.patch.441909f0e675@nixpkgs.nixlore.dev>
In-Reply-To: <464324@nixpkgs.nixlore.dev>
References: <464324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464324/commits/441909f0e6752aff1afd40cce1a02d0f6afede3f
X-GitHub-Login: vaporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anchor/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index d2fee84605a2..93d606998cdb 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -1,22 +1,27 @@
 {
   lib,
+  perl,
   rustPlatform,
   fetchFromGitHub,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "anchor";
-  version = "0.31.1";
+  version = "0.32.1";
 
   src = fetchFromGitHub {
     owner = "coral-xyz";
     repo = "anchor";
     tag = "v${version}";
-    hash = "sha256-pvD0v4y7DilqCrhT8iQnAj5kBxGQVqNvObJUBzFLqzA=";
+    hash = "sha256-oyCe8STDciRtdhOWgJrT+k50HhUWL2LSG8m4Ewnu2dc=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-fjhLA+utQdgR75wg+/N4VwASW6+YBHglRPj14sPHmGA=";
+  nativeBuildInputs = [
+    perl
+  ];
+
+  cargoHash = "sha256-XrVvhJ1lFLBA+DwWgTV34jufrcjszpbCgXpF+TUoEvo=";
 
   checkFlags = [
     # the following test cases try to access network, skip them
