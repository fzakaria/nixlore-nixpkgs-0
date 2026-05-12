From: =?utf-8?q?H=C4=93sperus?= <hesprs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] remove conditional wrappers in installing Obsidian CLI
Date: Tue, 12 May 2026 15:35:56 +0000
Message-ID: <519461.patch.f2a68627f995@nixpkgs.nixlore.dev>
In-Reply-To: <519461@nixpkgs.nixlore.dev>
References: <519461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519461/commits/f2a68627f995efd92c3628cc8bed691f653504f6
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 44302349e30a..c62fd2dc5cef 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -129,10 +129,7 @@ let
         --set GSETTINGS_SCHEMA_DIR "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" \
         --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share:${pkgs.gsettings-desktop-schemas}/share"
 
-      if [ -f "$out/share/obsidian/obsidian-cli" ]; then
-        install -m 755 -D "$out/share/obsidian/obsidian-cli" $out/bin/obsidian-cli
-      fi
-
+      install -m 755 -D "$out/share/obsidian/obsidian-cli" $out/bin/obsidian-cli
       install -m 444 -D "${desktopItem}/share/applications/"* -t $out/share/applications/
 
       for size in 16 24 32 48 64 128 256 512; do
@@ -169,9 +166,7 @@ let
       mkdir -p $out/{Applications/${appname}.app,bin}
       cp -R . $out/Applications/${appname}.app
       makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/obsidian
-      if [ -f "$out/Applications/${appname}.app/Contents/MacOS/obsidian-cli" ]; then
-        makeWrapper $out/Applications/${appname}.app/Contents/MacOS/obsidian-cli $out/bin/obsidian-cli
-      fi
+      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/obsidian-cli $out/bin/obsidian-cli
       runHook postInstall
     '';
   };
