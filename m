From: "Sandro Marques" <me@sandro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: 26.6.2 -> 26.9
Date: Sun, 13 Sep 2026 09:40:50 +0000
Message-ID: <562838.patch.0a1716421f47@nixpkgs.nixlore.dev>
In-Reply-To: <562838@nixpkgs.nixlore.dev>
References: <562838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562838/commits/0a1716421f47f6c89d70fe4eb5d9f6c6ef7ae7cc
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades WiVRn from 26.6.2 to 26.9. Release notes: https://github.com/WiVRn/WiVRn/releases/tag/v26.9.

Also upgrades Monado to commit [f037264d23e2472a444a157370647fcd601ed81b](https://gitlab.freedesktop.org/monado/monado/-/commit/f037264d23e2472a444a157370647fcd601ed81b), as per WiVRn's [monado-rev](https://github.com/WiVRn/WiVRn/blob/v26.9/monado-rev).

PulseAudio support has been removed in WiVRn/WiVRn@52dc6293104f5368bf7fdb48780834190266397c.

Confirmed working on a Quest 3:

```shell
$ nix run .#wivrn
WiVRn 26.9 starting
For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
Service published: kurisu
Client connected
Server started, PID 68354
 INFO [ipc_server_main_common] WiVRn 'v26.9' starting up...
Setting the OpenVR compatibility library to /nix/store/lqvmq8bvhs78lh4dy363d0q1zdilpga2-xrizer-0.5/lib/xrizer
...
 INFO [client_connected] Client 1 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 1
	application_name: 'wayvr'
...
 INFO [client_connected] Client 2 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 2
	application_name: 'libmonado'
```
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/wi/wivrn/package.nix                 | 14 +++++---------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b24fe2932972..17fb34781af2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -185,6 +185,8 @@
 
 - `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
 
+- `wivrn` has dropped support for PulseAudio in 26.9. WiVRn now only supports audio through PipeWire.
+
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index b981a1edcdef..4d7f2d9413bf 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -25,7 +25,6 @@
   libdrm,
   libGL,
   libnotify,
-  libpulseaudio,
   librsvg,
   libva,
   libx11,
@@ -56,13 +55,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "26.6.2";
+  version = "26.9";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5e0XeP5DCdVrSQeDgNuCZP5McRbwybnpKuJw9cxHNPI=";
+    hash = "sha256-/kXgbku/4EeYY5YTwtY71csgxOP8bRACLqOvKXolg5g=";
   };
 
   monado = applyPatches {
@@ -70,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
       domain = "gitlab.freedesktop.org";
       owner = "monado";
       repo = "monado";
-      rev = "1b526bb3a0ff326ecd05af4c2c541407f53c6d4b";
-      hash = "sha256-SzuCQ1uX15vFGwGt3gswlVF2Su8sIND4R3tsTJ4T1LY=";
+      rev = "f037264d23e2472a444a157370647fcd601ed81b";
+      hash = "sha256-exHbecudAy57szL7kut7/fBYCoekEs3riZzhMtFWS/c=";
     };
 
     postPatch = ''
@@ -141,7 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     libdrm
     libnotify
-    libpulseaudio
     librsvg
     libva
     nlohmann_json
@@ -161,8 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeFeature "WIVRN_OPENXR_MANIFEST_TYPE" "absolute")
     (lib.cmakeBool "WIVRN_OPENXR_MANIFEST_ABI" clientLibOnly)
-    (lib.cmakeFeature "GIT_DESC" "v${finalAttrs.version}")
-    (lib.cmakeFeature "GIT_COMMIT" "v${finalAttrs.version}")
+    (lib.cmakeFeature "GIT_TAG" "v${finalAttrs.version}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONADO" "${finalAttrs.monado}")
   ]
   ++ lib.optionals (!clientLibOnly) [
@@ -171,7 +168,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WIVRN_USE_VULKAN_ENCODE" true)
     (lib.cmakeBool "WIVRN_USE_X264" true)
     (lib.cmakeBool "WIVRN_USE_PIPEWIRE" true)
-    (lib.cmakeBool "WIVRN_USE_PULSEAUDIO" true)
     (lib.cmakeBool "WIVRN_FEATURE_STEAMVR_LIGHTHOUSE" true)
     (lib.cmakeFeature "OVR_COMPAT_SEARCH_PATH" ovrCompatSearchPaths)
   ];
