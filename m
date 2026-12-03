From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kodi: remove nonexistent `LIRC_DEVICE` variable
Date: Thu, 03 Dec 2026 17:47:26 +0000
Message-ID: <597141.patch.f843c1a30490@nixpkgs.nixlore.dev>
In-Reply-To: <597141@nixpkgs.nixlore.dev>
References: <597141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597141/commits/f843c1a30490d855c5afc521438704cbde9e935f
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hasn't existed since <https://github.com/xbmc/xbmc/commit/6e156bea5bf3a7fb8967e888238b6a07b967a90b>, which landed in kodi 18.0.
---
 pkgs/applications/video/kodi/unwrapped.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index c669317bceaf..ccde76e7413b 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -448,7 +448,6 @@ stdenv.mkDerivation (
       "-DENABLE_INTERNAL_RapidJSON=OFF"
       "-DENABLE_OPTICAL=${if opticalSupport then "ON" else "OFF"}"
       "-DENABLE_VDPAU=${if vdpauSupport then "ON" else "OFF"}"
-      "-DLIRC_DEVICE=/run/lirc/lircd"
       "-DSWIG_EXECUTABLE=${buildPackages.swig}/bin/swig"
       "-DFLATBUFFERS_FLATC_EXECUTABLE=${buildPackages.flatbuffers}/bin/flatc"
       "-DPYTHON_EXECUTABLE=${buildPackages.python3Packages.python}/bin/python"
