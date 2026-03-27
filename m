From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osimum: fix desktop item
Date: Fri, 27 Mar 2026 15:18:39 +0000
Message-ID: <504130.patch.84b4eb0bed55@nixpkgs.nixlore.dev>
In-Reply-To: <504130@nixpkgs.nixlore.dev>
References: <504130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504130/commits/84b4eb0bed558334032cb43febb1962bab4999a4
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index f3b7376034be..e81a1e258de1 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
     ln -s $out/opt/resources/assets/icons/256x256.png $out/share/pixmaps/osmium.png
     ln -s $out/opt/resources/assets/icons/256x256.png $out/share/icons/hicolor/256x256/apps/osmium.png
 
+    ln -s "$desktopItem/share/applications" $out/share
+
     runHook postInstall
   '';
 
