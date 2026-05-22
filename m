From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] hasmail: drop
Date: Fri, 22 May 2026 00:03:26 +0000
Message-ID: <522843.patch.f6ef66e41b9a@nixpkgs.nixlore.dev>
In-Reply-To: <522843@nixpkgs.nixlore.dev>
References: <522843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522843/commits/f6ef66e41b9a551d9d3ce9d32a07c222c3252c7f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.5-high
---
 pkgs/by-name/ha/hasmail/package.nix | 43 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ha/hasmail/package.nix

diff --git a/pkgs/by-name/ha/hasmail/package.nix b/pkgs/by-name/ha/hasmail/package.nix
deleted file mode 100644
index e562a4a24ad6..000000000000
--- a/pkgs/by-name/ha/hasmail/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  pkg-config,
-  pango,
-  cairo,
-  gtk2,
-}:
-
-buildGoModule {
-  pname = "hasmail-unstable";
-  version = "2019-08-24";
-
-  src = fetchFromGitHub {
-    owner = "jonhoo";
-    repo = "hasmail";
-    rev = "eb52536d26815383bfe5990cd5ace8bb9d036c8d";
-    hash = "sha256-QcUk2+JmKWfmCy46i9gna5brWS4r/D6nC6uG2Yvi09w=";
-  };
-
-  vendorHash = "sha256-kWGNsCekWI7ykcM4k6qukkQtyx3pnPerkb0WiFHeMIk=";
-
-  doCheck = false;
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    pango
-    cairo
-    gtk2
-  ];
-
-  meta = {
-    description = "Simple tray icon for detecting new email on IMAP servers";
-    mainProgram = "hasmail";
-    homepage = "https://github.com/jonhoo/hasmail";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71405fa29d29..a999b542c1b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -988,6 +988,7 @@ mapAliases {
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
+  hasmail = throw "'hasmail' has been removed, as the GTK 2 project is no longer maintained upstream."; # Added 2026-05-22
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16
