From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] speechd: add pipewire option
Date: Sun, 14 Dec 2025 17:35:03 +0000
Message-ID: <470797.patch.484d0a73bdc3@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797/commits/484d0a73bdc3fba87e59aac481d8a59661445093
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this option come from here:

https://github.com/brailcom/speechd/blob/fbdb6b0bf25e1ec105d5d76e8fcd8a118e97c582/configure.ac#L496

Only adding it after `pulse` since the pipewire support is only initial according to [0.12 changelog](https://github.com/brailcom/speechd/releases/tag/0.12.0) and there have been [issues reported with it](https://github.com/brailcom/speechd/issues/884#issuecomment-3083838604).
---
 pkgs/by-name/sp/speechd/package.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix     | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 5de03a52e775..f0779bb3e7c3 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -18,6 +18,8 @@
   libsndfile,
   withLibao ? true,
   libao,
+  withPipewire ? true,
+  pipewire,
   withPulse ? false,
   libpulseaudio,
   withAlsa ? false,
@@ -85,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     systemdMinimal # libsystemd
   ]
+  ++ lib.optionals withPipewire [
+    pipewire
+  ]
   ++ lib.optionals withAlsa [
     alsa-lib
   ]
@@ -111,11 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
     [
       "--sysconfdir=/etc"
       # Audio method falls back from left to right.
-      "--with-default-audio-method=\"libao,pulse,alsa,oss\""
+      "--with-default-audio-method=\"libao,pulse,pipewire,alsa,oss\""
       "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
       "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
       (withFeature withPulse "pulse")
       (withFeature withLibao "libao")
+      (withFeature withPipewire "pipewire")
       (withFeature withAlsa "alsa")
       (withFeature withOss "oss")
       (withFeature withEspeak "espeak-ng")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8329ef5cb86..cee78b469ec0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6591,6 +6591,7 @@ with pkgs;
     withFlite = false;
     withEspeak = false;
     withPico = false;
+    withPipewire = false;
     libsOnly = true;
   };
 
