From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] gale: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:25 +0000
Message-ID: <574150.patch.1c8fe98f3131@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/1c8fe98f313105e4a8aa6fa1453bc5cc48e9d963
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ga/gale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index c79f6a3fb01a..ca476a612057 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -98,6 +98,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  postInstall = ''
+    install -Dm644 flatpak/com.kesomannen.gale.metainfo.xml -t $out/share/metainfo
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
