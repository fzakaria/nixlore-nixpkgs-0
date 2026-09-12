From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks: drop
Date: Sat, 12 Sep 2026 23:19:19 +0000
Message-ID: <562715.patch.b4083da05ade@nixpkgs.nixlore.dev>
In-Reply-To: <562715@nixpkgs.nixlore.dev>
References: <562715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562715/commits/b4083da05ade6a9251e3b845d3d4760286ca1c30
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks/package.nix | 68 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/go/gomuks/package.nix

diff --git a/pkgs/by-name/go/gomuks/package.nix b/pkgs/by-name/go/gomuks/package.nix
deleted file mode 100644
index a62d200a971c..000000000000
--- a/pkgs/by-name/go/gomuks/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  makeDesktopItem,
-  makeWrapper,
-  libnotify,
-  olm,
-  pulseaudio,
-  sound-theme-freedesktop,
-}:
-
-buildGoModule rec {
-  pname = "gomuks";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "gomuks";
-    repo = "gomuks";
-    rev = "v${version}";
-    sha256 = "sha256-bDJXo8d9K5UO599HDaABpfwc9/dJJy+9d24KMVZHyvI=";
-  };
-
-  vendorHash = "sha256-0my58bVKLWbdTwhAnXMruNjujd07NXFn4bkRe1cUYpE=";
-
-  doCheck = false;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ olm ];
-
-  postInstall = ''
-    cp -r ${
-      makeDesktopItem {
-        name = "net.maunium.gomuks.desktop";
-        exec = "@out@/bin/gomuks";
-        terminal = true;
-        desktopName = "Gomuks";
-        genericName = "Matrix client";
-        categories = [
-          "Network"
-          "Chat"
-        ];
-        comment = meta.description;
-      }
-    }/* $out/
-    substituteAllInPlace $out/share/applications/*
-    wrapProgram $out/bin/gomuks \
-      --prefix PATH : "${
-        lib.makeBinPath (
-          lib.optionals stdenv.hostPlatform.isLinux [
-            libnotify
-            pulseaudio
-          ]
-        )
-      }" \
-      --set-default GOMUKS_SOUND_NORMAL "${sound-theme-freedesktop}/share/sounds/freedesktop/stereo/message-new-instant.oga" \
-      --set-default GOMUKS_SOUND_CRITICAL "${sound-theme-freedesktop}/share/sounds/freedesktop/stereo/complete.oga"
-  '';
-
-  meta = {
-    homepage = "https://maunium.net/go/gomuks/";
-    description = "Terminal based Matrix client written in Go";
-    mainProgram = "gomuks";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ chvp ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97c00cce4d15..ce73db99dfce 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1067,6 +1067,7 @@ mapAliases {
   godot_4_4-export-templates = throw "'godot_4_4-export-templates' has been renamed to/replaced by 'godot_4_4-export-templates-bin'"; # Converted to throw 2025-10-27
   goldendict = throw "'goldendict' has been removed as upstream goldendict/goldendict is unmaintained and depends on deprecated qtwebkit; use the actively-developed Qt6 fork 'goldendict-ng' instead"; # Added 2026-04-26
   goldwarden = throw "'goldwarden' has been removed, as it no longer works with new Bitwarden versions and is abandoned upstream"; # Added 2025-09-16
+  gomuks = throw "'gomuks' has been removed as the old terminal client was discontinued. Consider using `gomuks-web` or `gomuks-desktop` instead."; # Added 2026-09-12
   goocanvas2 = warnAlias "'goocanvas2' has been renamed to goocanvas_2" goocanvas_2; # Added 2026-01-17
   goocanvas3 = warnAlias "'goocanvas3' has been renamed to goocanvas_3" goocanvas_3; # Added 2026-01-17
   goocanvas = warnAlias "'goocanvas' has been renamed to goocanvas_1" goocanvas_1; # Added 2026-01-17
