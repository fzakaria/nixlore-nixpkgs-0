From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] senpai: install desktop file and icons
Date: Fri, 17 Oct 2025 11:51:43 +0000
Message-ID: <452903.patch.03082c7e38f1@nixpkgs.nixlore.dev>
In-Reply-To: <452903@nixpkgs.nixlore.dev>
References: <452903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452903/commits/03082c7e38f14f1ece3ccd672542c5617d9ab8ac
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/senpai/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
index f204aa91bf51..ee217158ea89 100644
--- a/pkgs/by-name/se/senpai/package.nix
+++ b/pkgs/by-name/se/senpai/package.nix
@@ -33,6 +33,10 @@ buildGoModule rec {
     scdoc < doc/senpai.1.scd > doc/senpai.1
     scdoc < doc/senpai.5.scd > doc/senpai.5
     installManPage doc/senpai.*
+    install -D -m 444 -t $out/share/applications contrib/senpai.desktop
+    install -D -m 444 res/icon.48.png $out/share/icons/hicolor/48x48/apps/senpai.png
+    install -D -m 444 res/icon.128.png $out/share/icons/hicolor/128x128/apps/senpai.png
+    install -D -m 444 res/icon.svg $out/share/icons/hicolor/scalable/apps/senpai.svg
   '';
 
   passthru.updateScript = nix-update-script { };
