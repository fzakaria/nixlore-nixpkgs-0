From: "Dmytro Onypko" <vaporif@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix linux
Date: Sun, 23 Nov 2025 17:09:35 +0000
Message-ID: <464324.patch.2bede16a75a1@nixpkgs.nixlore.dev>
In-Reply-To: <464324@nixpkgs.nixlore.dev>
References: <464324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464324/commits/2bede16a75a1f8540418904dd56eed22498d923f
X-GitHub-Login: vaporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anchor/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index 93d606998cdb..2041c3280ad4 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -3,6 +3,9 @@
   perl,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  udev,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +22,11 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     perl
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udev
   ];
 
   cargoHash = "sha256-XrVvhJ1lFLBA+DwWgTV34jufrcjszpbCgXpF+TUoEvo=";
