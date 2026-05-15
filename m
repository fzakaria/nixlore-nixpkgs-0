From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gomuks: remove
Date: Fri, 15 May 2026 12:36:57 +0000
Message-ID: <520426.patch.fdcd9f82ce42@nixpkgs.nixlore.dev>
In-Reply-To: <520426@nixpkgs.nixlore.dev>
References: <520426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520426/commits/fdcd9f82ce42f98b6be9d6156812527f08451424
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks/package.nix | 68 ------------------------------
 1 file changed, 68 deletions(-)
 delete mode 100644 pkgs/by-name/go/gomuks/package.nix

diff --git a/pkgs/by-name/go/gomuks/package.nix b/pkgs/by-name/go/gomuks/package.nix
deleted file mode 100644
index b938f1e0ec56..000000000000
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
-    owner = "tulir";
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
