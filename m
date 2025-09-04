From: "neil-lobo" <neil_edward_lobo@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino{2,7}: patch elf rpath with libpulseaudio
Date: Thu, 04 Sep 2025 04:10:32 +0000
Message-ID: <440048.patch.bbe4974cda93@nixpkgs.nixlore.dev>
In-Reply-To: <440048@nixpkgs.nixlore.dev>
References: <440048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440048/commits/bbe4974cda93e630e0c504479cb754f7526a3611
X-GitHub-Login: neil-lobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add pulseaudio to RUNPATH so miniaudio is able to load it
---
 pkgs/by-name/ch/chatterino2/common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
index 3f45d34812a9..e9f0c519bbc2 100644
--- a/pkgs/by-name/ch/chatterino2/common.nix
+++ b/pkgs/by-name/ch/chatterino2/common.nix
@@ -10,6 +10,8 @@
   libnotify,
   libavif,
   kdePackages,
+  autoPatchelfHook,
+  libpulseaudio,
 }:
 
 stdenv.mkDerivation {
@@ -17,7 +19,8 @@ stdenv.mkDerivation {
     cmake
     pkg-config
     kdePackages.wrapQtAppsHook
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs =
     (with kdePackages; [
@@ -38,6 +41,8 @@ stdenv.mkDerivation {
     ]
     ++ lib.optional enableAvifSupport libavif;
 
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio ];
+
   preConfigure = ''
     if [[ -f "$src/GIT_HASH" ]]; then
       export GIT_HASH="$(cat $src/GIT_HASH)"
