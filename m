From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-bin: add libva and libkrb5 to the runtime path
Date: Sat, 03 Oct 2026 11:01:10 +0000
Message-ID: <569753.patch.1ba0e5181cfc@nixpkgs.nixlore.dev>
In-Reply-To: <569753@nixpkgs.nixlore.dev>
References: <569753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569753/commits/1ba0e5181cfce787f5e5cbb131ee9c4eea0fa68d
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prebuilt Electron loads libva.so.2 and libva-drm.so.2 for VA-API and
libgssapi_krb5.so.2 for HTTP Negotiate authentication. electronLibPath
provides neither, so the runtime cannot initialize these backends.

Add the libraries to the existing runtime path, alongside the related
media and authentication dependencies. Application feature flags and
authentication policies remain unchanged.
---
 pkgs/development/tools/electron/binary/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 48825be4f3e7..9c32bcfd9c35 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -12,6 +12,7 @@
   at-spi2-atk,
   libdrm,
   libgbm,
+  libva,
   libxkbcommon,
   libxshmfence,
   libGL,
@@ -35,6 +36,7 @@
   pango,
   systemd,
   pciutils,
+  libkrb5,
   libnotify,
   pipewire,
   libsecret,
@@ -121,10 +123,12 @@ let
     libnotify
     pipewire
     libsecret
+    libkrb5
     libpulseaudio
     speechd-minimal
     libdrm
     libgbm
+    libva
     libxkbcommon
     libxshmfence
     libGL
