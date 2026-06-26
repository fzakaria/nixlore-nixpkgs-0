From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oui: 0.1.8 -> 2.0.6
Date: Fri, 26 Jun 2026 21:18:54 +0000
Message-ID: <535819.patch.8178992f0522@nixpkgs.nixlore.dev>
In-Reply-To: <535819@nixpkgs.nixlore.dev>
References: <535819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535819/commits/8178992f052233d94980d1f99e5be2dc8e93027c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ecefb1e84ae6e01b686fee3f4772336fe99bbdd)
---
 pkgs/by-name/ou/oui/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ou/oui/package.nix b/pkgs/by-name/ou/oui/package.nix
index ded93ea16c97..7e7506a684c8 100644
--- a/pkgs/by-name/ou/oui/package.nix
+++ b/pkgs/by-name/ou/oui/package.nix
@@ -2,20 +2,29 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "oui";
-  version = "0.1.8";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "thatmattlove";
     repo = "oui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RLm8V2fLFvOwjnnq16ZmhwVdtgXPaehan7JTX3Xz30w=";
+    hash = "sha256-fNG20pryfs6bDjeexpf8UlevHatY6zdvGCHSFrfz8io=";
   };
 
-  vendorHash = "sha256-TLVw4tnfvgK2h/Xj5LNNjDG4WQ83Bw8yBhZc16Tjmws=";
+  vendorHash = "sha256-EOu9imj0YwYhHX7ZzE9BzhkoDitC5AHjlwoWmQs0Rj4=";
+
+  checkFlags = [
+    # These tests require live IEEE network access, a local PostgreSQL server,
+    # and a writable home directory.
+    "-skip=^Test_(CollectAll|New)$"
+  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "MAC Address CLI Toolkit";
