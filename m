From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quarkdown: add updateScript
Date: Thu, 05 Nov 2026 14:39:26 +0000
Message-ID: <583640.patch.48a743c5c297@nixpkgs.nixlore.dev>
In-Reply-To: <583640@nixpkgs.nixlore.dev>
References: <583640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583640/commits/48a743c5c297db8a97f64a42dd6038c84836a18b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update detects the gradle mitmCache and regenerates deps.json itself.

Assisted-by: Claude Sonnet 5.5
(cherry picked from commit cfd94e839e658ef984c20d5b5bffd0d2e23934c6)
---
 pkgs/by-name/qu/quarkdown/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
index ff2f9310b93a..416827c757ca 100644
--- a/pkgs/by-name/qu/quarkdown/package.nix
+++ b/pkgs/by-name/qu/quarkdown/package.nix
@@ -7,6 +7,7 @@
   dart-sass,
   libarchive,
   makeWrapper,
+  nix-update-script,
 }:
 
 let
@@ -101,6 +102,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Modern Markdown-based typesetting system";
     homepage = "https://github.com/iamgio/quarkdown";
