From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oyui: fix build
Date: Sun, 08 Nov 2026 08:09:12 +0000
Message-ID: <584856.patch.a68d70959d1e@nixpkgs.nixlore.dev>
In-Reply-To: <584856@nixpkgs.nixlore.dev>
References: <584856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584856/commits/a68d70959d1e47a92466aee4b29846e0340ef19d
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oy/oyui/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oy/oyui/package.nix b/pkgs/by-name/oy/oyui/package.nix
index 1cb665f30ebc..86aa7d0f1dda 100644
--- a/pkgs/by-name/oy/oyui/package.nix
+++ b/pkgs/by-name/oy/oyui/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  oniguruma,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-3XzTbrEDFzCf2rsvJu/foiDYEoO4lLMsr+4t9nDYv34=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
