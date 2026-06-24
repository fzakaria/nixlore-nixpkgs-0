From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] quick-sasl: Switch to gitUpdater
Date: Wed, 24 Jun 2026 19:15:19 +0000
Message-ID: <535045.patch.0635abd1f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/0635abd1f6a0d23b02d1fb8cff0ec8253f7754c4
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-sasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quick-sasl/package.nix b/pkgs/by-name/qu/quick-sasl/package.nix
index c322e79d7d5f..a60cabc33fe9 100644
--- a/pkgs/by-name/qu/quick-sasl/package.nix
+++ b/pkgs/by-name/qu/quick-sasl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  gitUpdater,
   pkg-config,
   cmake,
   arpa2cm,
@@ -12,7 +13,6 @@
   libkrb5,
   libev,
   e2fsprogs,
-  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     e2fsprogs
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Gentle wrapper around any SASL implementation";
