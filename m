From: "Tim Niedermeier" <tim@niedermeier.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] franz: Add `pipewire` and `libpulseaudio` as dependencies for Franz
Date: Mon, 28 Jul 2025 22:57:43 +0000
Message-ID: <429210.patch.263b2edd2022@nixpkgs.nixlore.dev>
In-Reply-To: <429210@nixpkgs.nixlore.dev>
References: <429210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429210/commits/263b2edd202273d3745853382f14423fb571ff94
X-GitHub-Login: TimNiedermeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/franz/generic.nix         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index d9326450a3f0..e8019c32595c 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -26,6 +26,8 @@
   libgbm,
   libglvnd,
   libappindicator-gtk3,
+  pipewire,
+  libpulseaudio,
 }:
 
 # Helper function for building a derivation for Franz and forks.
@@ -99,6 +101,8 @@ stdenv.mkDerivation (
         cups
         expat
         stdenv.cc.cc
+        pipewire
+        libpulseaudio
       ];
     runtimeDependencies = [
       libglvnd
@@ -106,6 +110,8 @@ stdenv.mkDerivation (
       (lib.getLib udev)
       libnotify
       libappindicator-gtk3
+      pipewire
+      libpulseaudio
     ];
 
     installPhase = ''
