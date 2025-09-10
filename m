From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] obs-studio-plugins.obs-nvfb: remove due to glx removal
Date: Wed, 10 Sep 2025 05:23:24 +0000
Message-ID: <441672.patch.5dfc49b9c29b@nixpkgs.nixlore.dev>
In-Reply-To: <441672@nixpkgs.nixlore.dev>
References: <441672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441672/commits/5dfc49b9c29b71438c892de801bcf495779c36e6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated on the README for obs-nvfb, OBS Studio v28 removed GLX
support. As we're on version 31.0.4, it's time we remove obs-nvfb. It
has not been maintained in 3 years and it looks like GLX support in OBS
Studio will not be coming back.
---
 .../video/obs-studio/plugins/default.nix      |  2 -
 .../video/obs-studio/plugins/obs-nvfbc.nix    | 43 -------------------
 2 files changed, 45 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index b52c9f523d46..d0cc348da0ec 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -64,8 +64,6 @@
 
   obs-noise = callPackage ./obs-noise.nix { };
 
-  obs-nvfbc = callPackage ./obs-nvfbc.nix { };
-
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix { };
 
   obs-recursion-effect = callPackage ./obs-recursion-effect.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix b/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
deleted file mode 100644
index f1120c7c255e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  obs-studio,
-  libGL,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-nvfbc";
-  version = "0.0.7";
-
-  src = fetchFromGitLab {
-    owner = "fzwoch";
-    repo = "obs-nvfbc";
-    rev = "v${version}";
-    hash = "sha256-AJ3K0O1vrixskn+/Tpg7LsgRO8N4sgDo1Y6gg3CwGVo=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ];
-  buildInputs = [
-    obs-studio
-    libGL
-    libX11
-  ];
-
-  meta = with lib; {
-    description = "OBS Studio source plugin for NVIDIA FBC API";
-    homepage = "https://gitlab.com/fzwoch/obs-nvfbc";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ babbaj ];
-    platforms = [ "x86_64-linux" ];
-    broken = true;
-  };
-}
