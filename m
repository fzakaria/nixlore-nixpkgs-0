From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-discord-presence: fix build with system libgit2
Date: Tue, 10 Nov 2026 17:54:30 +0000
Message-ID: <586291.patch.22c7c0b47c3f@nixpkgs.nixlore.dev>
In-Reply-To: <586291@nixpkgs.nixlore.dev>
References: <586291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586291/commits/22c7c0b47c3f57b788b68a31d6bb7841d0bcfbcf
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-discord-presence/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
index b93a0026084f..d6fde49ace75 100644
--- a/pkgs/by-name/ze/zed-discord-presence/package.nix
+++ b/pkgs/by-name/ze/zed-discord-presence/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  libgit2,
   nix-update-script,
 }:
 
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [ "--package discord-presence-lsp" ];
   cargoHash = "sha256-oSUrQ6d5A4grI69j0NBr06WtIUnwV9AEkZuqW2IzKSQ=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
