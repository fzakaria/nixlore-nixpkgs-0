From: "capi1O" <18724661+capi1O@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beeper: add libunity runtime dependency
Date: Tue, 09 Jun 2026 13:46:49 +0000
Message-ID: <529945.patch.7afc7d29e111@nixpkgs.nixlore.dev>
In-Reply-To: <529945@nixpkgs.nixlore.dev>
References: <529945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529945/commits/7afc7d29e111956756cd158a7be019573aa18143
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 099714c8de11..43221a120944 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -44,7 +44,11 @@ appimageTools.wrapAppImage {
 
   src = appimageContents;
 
-  extraPkgs = pkgs: [ pkgs.libsecret ];
+  # add libunity because Electron loads it dynamically for app.setBadgeCount();
+  extraPkgs = pkgs: [
+    pkgs.libsecret
+    pkgs.libunity
+  ];
 
   extraInstallCommands = ''
     install -Dm 644 ${appimageContents}/beepertexts.png $out/share/icons/hicolor/512x512/apps/beepertexts.png
