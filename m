From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaultwarden-webvault: delete sourcemaps
Date: Sun, 08 Nov 2026 19:26:09 +0000
Message-ID: <585066.patch.9372e0ef6742@nixpkgs.nixlore.dev>
In-Reply-To: <585066@nixpkgs.nixlore.dev>
References: <585066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585066/commits/9372e0ef6742e2b497ce29e68317b5acfdf7df02
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves ~80mb of space.
---
 pkgs/by-name/va/vaultwarden/webvault.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
index 6e4bf17502e4..ca328fd58738 100644
--- a/pkgs/by-name/va/vaultwarden/webvault.nix
+++ b/pkgs/by-name/va/vaultwarden/webvault.nix
@@ -50,6 +50,7 @@ buildNpmPackage rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/vaultwarden
+    find apps/web/build -name '*.map' -delete
     mv apps/web/build $out/share/vaultwarden/vault
     runHook postInstall
   '';
