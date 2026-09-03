From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio-dlna: drop
Date: Thu, 03 Sep 2026 07:13:52 +0000
Message-ID: <559411.patch.168807201806@nixpkgs.nixlore.dev>
In-Reply-To: <559411@nixpkgs.nixlore.dev>
References: <559411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559411/commits/168807201806dd6d27af6e2cbad0277961f545ed
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fork is inactive since 2022: https://github.com/Cygn/pulseaudio-dlna
---
 ...etup.py-remove-dbus-python-from-list.patch | 25 ------
 pkgs/by-name/pu/pulseaudio-dlna/package.nix   | 80 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/pu/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch
 delete mode 100644 pkgs/by-name/pu/pulseaudio-dlna/package.nix

diff --git a/pkgs/by-name/pu/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch b/pkgs/by-name/pu/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch
deleted file mode 100644
index 2f38386f96c0..000000000000
--- a/pkgs/by-name/pu/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From a4bf7df795146c843696daee8c02826ba0034298 Mon Sep 17 00:00:00 2001
-From: Florian Klink <flokli@flokli.de>
-Date: Sun, 21 Nov 2021 12:04:48 +0100
-Subject: [PATCH] setup.py: remove dbus-python from list
-
-I wasn't able to convince setuptools to find this.
----
- setup.py | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/setup.py b/setup.py
-index 61d6831..013fff3 100644
---- a/setup.py
-+++ b/setup.py
-@@ -42,7 +42,6 @@ setuptools.setup(
-     install_requires=[
-     'docopt',
-     'chardet',
--    'dbus-python',
-     'docopt',
-     'requests',
-     'setproctitle',
--- 
-2.33.1
-
diff --git a/pkgs/by-name/pu/pulseaudio-dlna/package.nix b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
deleted file mode 100644
index f8fc1118d21b..000000000000
--- a/pkgs/by-name/pu/pulseaudio-dlna/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  python3Packages,
-  mp3Support ? true,
-  lame,
-  opusSupport ? true,
-  opus-tools,
-  faacSupport ? false,
-  faac,
-  flacSupport ? true,
-  flac,
-  soxSupport ? true,
-  sox,
-  vorbisSupport ? true,
-  vorbis-tools,
-  pulseaudio,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "pulseaudio-dlna";
-  version = "unstable-2021-11-09";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Cygn";
-    repo = "pulseaudio-dlna";
-    rev = "637a2e7bba2277137c5f12fb58e63100dab7cbe6";
-    sha256 = "sha256-Oda+zQQJE2D3fiNWTzxYvI8cZVHG5JAoV2Wf5Z6IU3M=";
-  };
-
-  patches = [
-    ./0001-setup.py-remove-dbus-python-from-list.patch
-  ];
-
-  propagatedBuildInputs =
-    with python3Packages;
-    [
-      dbus-python
-      docopt
-      requests
-      setproctitle
-      protobuf
-      psutil
-      chardet
-      netifaces
-      notify2
-      pyroute2
-      pygobject3
-      pychromecast
-      lxml
-      setuptools
-      zeroconf
-    ]
-    ++ lib.optional mp3Support lame
-    ++ lib.optional opusSupport opus-tools
-    ++ lib.optional faacSupport faac
-    ++ lib.optional flacSupport flac
-    ++ lib.optional soxSupport sox
-    ++ lib.optional vorbisSupport vorbis-tools;
-
-  # pulseaudio-dlna shells out to pactl to configure sinks and sources.
-  # As pactl might not be in $PATH, add --suffix it (so pactl configured by the
-  # user get priority)
-  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ pulseaudio ]}" ];
-
-  # upstream has no tests
-  checkPhase = ''
-    $out/bin/pulseaudio-dlna --help > /dev/null
-  '';
-
-  meta = {
-    description = "Lightweight streaming server which brings DLNA / UPNP and Chromecast support to PulseAudio and Linux";
-    mainProgram = "pulseaudio-dlna";
-    homepage = "https://github.com/Cygn/pulseaudio-dlna";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ mog ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..b6c3c205c53c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2087,6 +2087,7 @@ mapAliases {
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
   pulp = throw "'pulp' has been removed because it was unmaintained upstream"; # Added 2025-12-12
+  pulseaudio-dlna = throw "'pulseaudio-dlna' has been removed because its upstream fork is inactive and Debian removed it as RC-buggy; use 'pa-dlna' instead."; # Added 2026-09-02
   puppet = warnAlias "'puppet' has been replaced by 'openvox'" openvox; # Added 2026-07-07
   purescript-psa = throw "'purescript-psa' has been removed because it was unmaintained within nixpkgs"; # Added 2025-12-12
   purple-discord = throw "'purple-discord' has been renamed to/replaced by 'pidginPackages.purple-discord'"; # Converted to throw 2025-10-27
