From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] mediaharbor: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:34 +0000
Message-ID: <574150.patch.13206a16b5a3@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/13206a16b5a3b5b7c681c35d4ad8ed809d2bdd9e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/me/mediaharbor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 80ca5ba8053b..ba3039459b31 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -93,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p $out/bin $out/share
     install -Dm755 target/x86_64-unknown-linux-gnu/release/mediaharbor $out/bin/
     cp -r target/x86_64-unknown-linux-gnu/release/bundle/deb/MediaHarbor_*/data/usr/share/* $out/share/ || true
+    install -Dm644 packaging/flatpak/org.mediaharbor.MediaHarbor.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
