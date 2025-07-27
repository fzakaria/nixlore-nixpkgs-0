From: "emilyyf" <emilyyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/steam: Steam fails to launch
Date: Sun, 27 Jul 2025 22:09:01 +0000
Message-ID: <428938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428938
X-GitHub-Login: emilyyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When trying to start Steam it shows the following error:  `Error: You are missing the following 32-bit libraries, and Steam may not run: libc.so.6`.

After some time, it shows another popup saying that steamwebhelper couldn't be started.

It started after I regenerated the lock file and rebuilt the system.

### Steps to reproduce

Enable steam with `programs.steam.enable = true;` and start steam.

### Expected behaviour

Steam launch normaly

### Screenshots

_No response_

### Relevant log output

```console
[2025-07-27 18:49:41-0300] srt-logger[5691]: Log opened
[2025-07-27 18:49:41] steam.sh[5668]: Running Steam on nixos 25.05 64-bit
[2025-07-27 18:49:41] steam.sh[5668]: STEAM_RUNTIME is enabled automatically
[2025-07-27 18:49:41] setup.sh[5734]: Updating Steam runtime environment...
[2025-07-27 18:49:42] setup.sh[5734]: Forced use of runtime version for 32-bit libcurl-gnutls.so.4
[2025-07-27 18:49:42] steam.sh[5668]: Log already open
[2025-07-27 18:49:42] steam.sh[5668]: Using supervisor /home/emily/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
[2025-07-27 18:49:42] steam.sh[5668]: Error: You are missing the following 32-bit libraries, and Steam may not run:
[2025-07-27 18:49:42] libc.so.6
[2025-07-27 18:49:50] steam.sh[5668]: Steam client's requirements are satisfied
[2025-07-27 18:49:50] CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Startup - updater built Apr 21 2025 19:22:49
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Startup - Steam Client launched with: '/home/emily/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
[2025-07-27 18:49:50] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Using the following download hosts for Public, Realm steamglobal
[2025-07-27 18:49:50] [2025-07-27 18:49:50] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-07-27 18:49:50] ProcessMessagesFromChild: failed to read header data from socket - exiting
[2025-07-27 18:49:50] ProcessMessagesFromChild: failed to read header data from socket - exiting07/27 18:49:50 minidumps folder is set to /tmp/dumps
[2025-07-27 18:49:50] [2025-07-27 18:49:50] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:49:50] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:49:50] 
[2025-07-27 18:49:50] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:49:50] ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Verifying installation...
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Verifying file sizes only
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Unable to read and verify install manifest /home/emily/.local/share/Steam/package/steam_client_ubuntu12.installed
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Verification complete
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Downloading Update...
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Checking for available update...
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: waiting for download to finish
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: finished
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Downloaded new manifest: /steam_client_ubuntu12 version 1751405894, installed version 0, existing pending version 0
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file tenfoot_images_all.zip.vz.193cb8c4eb4446698ea2c0a9e8c4e6b6a623dac7_5572671 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file steamui_websrc_all.zip.vz.05bb3a83a2664fe30a6191908c1e08e43370113d_24467013 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file resources_misc_all.zip.vz.e86a975545f3ab21a77373870cb311ef93934b8c_2224876 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file resources_hidpi_all.zip.vz.3de815c3117712cb9eeb7ea4c8b275faf481dcfd_56342 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file resources_all.zip.vz.3c8b3203e5c69d75ea0684c2409b86fe4d0d6f83_2856188 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file strings_en_all.zip.e81f92fafe36427e99640e1c1e1d0323a4eee0b0 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file strings_all.zip.vz.67dc22b628f359d28fd6791a76f4d8a693aa6121_2013193 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file public_all.zip.vz.373630253b13965f5c29efb718b010b31a4422af_23717736 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file steamui_websrc_sounds_all.zip.vz.a2b25775b33d943e54c45d176558de379111ef5f_3220470 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file steamui_websrc_movies_all.zip.56d17b5a6eee7cc37f7101ac1621d488aa27f989 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file bins_ubuntu12.zip.vz.5cc501f754dd7f2c29d5b401daab722880118bdc_38469948 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file bins_sdk_ubuntu12.zip.vz.ba561fc550f9a25af64b43431b2f3fb46e712827_22598594 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file bins_codecs_ubuntu12.zip.vz.d90bc1494b8e64074dc29b184b2287dbc7ee7853_12581393 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file bins_misc_ubuntu12.zip.vz.f1dd636e24dd7f29cc5dc891249e541fd2fc2d89_18786219 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file webkit_ubuntu12.zip.vz.418308643ba023d441faf7941fccd29c1fc635d4_89732573 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file miles_ubuntu12.zip.vz.5093ef941e6e5195a60ab3259077694dec994016_295496 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file sdl3_ubuntu12.zip.vz.41ce9175cf38af9cd7178b742126ac1b20179821_11412960 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file steam_ubuntu12.zip.vz.762bda256eb938a0b74c0a66b3b72cbe037ccacc_3310529 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file runtime_scout_ubuntu12.zip.c12046f78720e65a14b7bb52491cf7a094efd35b missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Package file runtime_steamrt_ubuntu12.zip.vz.6b85a5777252c3dd5c706a6a7f88d4c22d53d7a2_76990501 missing or incorrect size
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Add pending download: https://client-update.steamstatic.com/tenfoot_images_all.zip.vz.193cb8c4eb4446698ea2c0a9e8c4e6b6a623dac7_5572671
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Add pending download: https://client-update.steamstatic.com/steamui_websrc_all.zip.vz.05bb3a83a2664fe30a6191908c1e08e43370113d_24467013
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Add pending download: https://client-update.steamstatic.com/resources_misc_all.zip.vz.e86a975545f3ab21a77373870cb311ef93934b8c_2224876
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Add pending download: https://client-update.steamstatic.com/resources_hidpi_all.zip.vz.3de815c3117712cb9eeb7ea4c8b275faf481dcfd_56342
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Add pending download: https://client-update.steamstatic.com/resources_all.zip.vz.3c8b3203e5c69d75ea0684c2409b86fe4d0d6f83_2856188
[2025-07-27 18:49:50] [2025-07-27 18:49:50] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/strings_en_all.zip.e81f92fafe36427e99640e1c1e1d0323a4eee0b0
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/strings_all.zip.vz.67dc22b628f359d28fd6791a76f4d8a693aa6121_2013193
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/public_all.zip.vz.373630253b13965f5c29efb718b010b31a4422af_23717736
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/steamui_websrc_sounds_all.zip.vz.a2b25775b33d943e54c45d176558de379111ef5f_3220470
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/steamui_websrc_movies_all.zip.56d17b5a6eee7cc37f7101ac1621d488aa27f989
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/bins_ubuntu12.zip.vz.5cc501f754dd7f2c29d5b401daab722880118bdc_38469948
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/bins_sdk_ubuntu12.zip.vz.ba561fc550f9a25af64b43431b2f3fb46e712827_22598594
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/bins_codecs_ubuntu12.zip.vz.d90bc1494b8e64074dc29b184b2287dbc7ee7853_12581393
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/bins_misc_ubuntu12.zip.vz.f1dd636e24dd7f29cc5dc891249e541fd2fc2d89_18786219
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/webkit_ubuntu12.zip.vz.418308643ba023d441faf7941fccd29c1fc635d4_89732573
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/miles_ubuntu12.zip.vz.5093ef941e6e5195a60ab3259077694dec994016_295496
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/sdl3_ubuntu12.zip.vz.41ce9175cf38af9cd7178b742126ac1b20179821_11412960
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/steam_ubuntu12.zip.vz.762bda256eb938a0b74c0a66b3b72cbe037ccacc_3310529
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/runtime_scout_ubuntu12.zip.c12046f78720e65a14b7bb52491cf7a094efd35b
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Add pending download: https://client-update.steamstatic.com/runtime_steamrt_ubuntu12.zip.vz.6b85a5777252c3dd5c706a6a7f88d4c22d53d7a2_76990501
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Manifest download: send request
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Downloading update (10,267 of 399,928 KB)...
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Downloading update (16,408 of 399,928 KB)...
[2025-07-27 18:49:51] [2025-07-27 18:49:51] Downloading update (23,018 of 399,928 KB)...
[2025-07-27 18:49:52] [2025-07-27 18:49:52] Downloading update (29,832 of 399,928 KB)...
[2025-07-27 18:49:52] [2025-07-27 18:49:52] Downloading update (35,968 of 399,928 KB)...
[2025-07-27 18:49:52] [2025-07-27 18:49:52] Downloading update (42,362 of 399,928 KB)...
[2025-07-27 18:49:52] [2025-07-27 18:49:52] Downloading update (48,788 of 399,928 KB)...
[2025-07-27 18:49:53] [2025-07-27 18:49:53] Downloading update (55,335 of 399,928 KB)...
[2025-07-27 18:49:53] [2025-07-27 18:49:53] Downloading update (61,998 of 399,928 KB)...
[2025-07-27 18:49:53] [2025-07-27 18:49:53] Downloading update (68,346 of 399,928 KB)...
[2025-07-27 18:49:53] [2025-07-27 18:49:53] Downloading update (74,834 of 399,928 KB)...
[2025-07-27 18:49:54] [2025-07-27 18:49:54] Downloading update (80,461 of 399,928 KB)...
[2025-07-27 18:49:54] [2025-07-27 18:49:54] Downloading update (88,127 of 399,928 KB)...
[2025-07-27 18:49:54] [2025-07-27 18:49:54] Downloading update (95,717 of 399,928 KB)...
[2025-07-27 18:49:55] [2025-07-27 18:49:55] Downloading update (102,093 of 399,928 KB)...
[2025-07-27 18:49:55] [2025-07-27 18:49:55] Downloading update (108,405 of 399,928 KB)...
[2025-07-27 18:49:55] [2025-07-27 18:49:55] Downloading update (114,951 of 399,928 KB)...
[2025-07-27 18:49:55] [2025-07-27 18:49:55] Downloading update (121,372 of 399,928 KB)...
[2025-07-27 18:49:56] [2025-07-27 18:49:56] Downloading update (128,156 of 399,928 KB)...
[2025-07-27 18:49:56] [2025-07-27 18:49:56] Downloading update (134,668 of 399,928 KB)...
[2025-07-27 18:49:56] [2025-07-27 18:49:56] Downloading update (141,084 of 399,928 KB)...
[2025-07-27 18:49:56] [2025-07-27 18:49:56] Downloading update (146,636 of 399,928 KB)...
[2025-07-27 18:49:57] [2025-07-27 18:49:57] Downloading update (154,482 of 399,928 KB)...
[2025-07-27 18:49:57] [2025-07-27 18:49:57] Downloading update (162,281 of 399,928 KB)...
[2025-07-27 18:49:57] [2025-07-27 18:49:57] Downloading update (168,792 of 399,928 KB)...
[2025-07-27 18:49:58] [2025-07-27 18:49:58] Downloading update (175,128 of 399,928 KB)...
[2025-07-27 18:49:58] [2025-07-27 18:49:58] Downloading update (181,532 of 399,928 KB)...
[2025-07-27 18:49:58] [2025-07-27 18:49:58] Downloading update (188,019 of 399,928 KB)...
[2025-07-27 18:49:58] [2025-07-27 18:49:58] Downloading update (194,561 of 399,928 KB)...
[2025-07-27 18:49:59] [2025-07-27 18:49:59] Downloading update (202,064 of 399,928 KB)...
[2025-07-27 18:49:59] [2025-07-27 18:49:59] Downloading update (208,496 of 399,928 KB)...
[2025-07-27 18:49:59] [2025-07-27 18:49:59] Downloading update (214,608 of 399,928 KB)...
[2025-07-27 18:49:59] [2025-07-27 18:49:59] Downloading update (220,992 of 399,928 KB)...
[2025-07-27 18:50:00] [2025-07-27 18:50:00] Downloading update (227,400 of 399,928 KB)...
[2025-07-27 18:50:00] [2025-07-27 18:50:00] Downloading update (233,832 of 399,928 KB)...
[2025-07-27 18:50:00] [2025-07-27 18:50:00] Downloading update (240,296 of 399,928 KB)...
[2025-07-27 18:50:00] [2025-07-27 18:50:00] Downloading update (246,641 of 399,928 KB)...
[2025-07-27 18:50:01] [2025-07-27 18:50:01] Downloading update (253,121 of 399,928 KB)...
[2025-07-27 18:50:01] [2025-07-27 18:50:01] Downloading update (259,373 of 399,928 KB)...
[2025-07-27 18:50:01] [2025-07-27 18:50:01] Downloading update (265,754 of 399,928 KB)...
[2025-07-27 18:50:01] [2025-07-27 18:50:01] Downloading update (272,054 of 399,928 KB)...
[2025-07-27 18:50:02] [2025-07-27 18:50:02] Downloading update (278,390 of 399,928 KB)...
[2025-07-27 18:50:02] [2025-07-27 18:50:02] Downloading update (284,514 of 399,928 KB)...
[2025-07-27 18:50:02] [2025-07-27 18:50:02] Downloading update (290,578 of 399,928 KB)...
[2025-07-27 18:50:02] [2025-07-27 18:50:02] Downloading update (296,807 of 399,928 KB)...
[2025-07-27 18:50:03] [2025-07-27 18:50:03] Downloading update (303,156 of 399,928 KB)...
[2025-07-27 18:50:03] [2025-07-27 18:50:03] Downloading update (309,587 of 399,928 KB)...
[2025-07-27 18:50:03] [2025-07-27 18:50:03] Downloading update (315,972 of 399,928 KB)...
[2025-07-27 18:50:03] [2025-07-27 18:50:03] Downloading update (322,257 of 399,928 KB)...
[2025-07-27 18:50:04] [2025-07-27 18:50:04] Downloading update (328,609 of 399,928 KB)...
[2025-07-27 18:50:04] [2025-07-27 18:50:04] Downloading update (334,716 of 399,928 KB)...
[2025-07-27 18:50:04] [2025-07-27 18:50:04] Downloading update (340,980 of 399,928 KB)...
[2025-07-27 18:50:04] [2025-07-27 18:50:04] Downloading update (347,480 of 399,928 KB)...
[2025-07-27 18:50:05] [2025-07-27 18:50:05] Downloading update (353,976 of 399,928 KB)...
[2025-07-27 18:50:05] [2025-07-27 18:50:05] Downloading update (360,488 of 399,928 KB)...
[2025-07-27 18:50:05] [2025-07-27 18:50:05] Downloading update (364,954 of 399,928 KB)...
[2025-07-27 18:50:06] [2025-07-27 18:50:06] Downloading update (371,892 of 399,928 KB)...
[2025-07-27 18:50:06] [2025-07-27 18:50:06] Downloading update (376,073 of 399,928 KB)...
[2025-07-27 18:50:06] [2025-07-27 18:50:06] Downloading update (380,333 of 399,928 KB)...
[2025-07-27 18:50:06] [2025-07-27 18:50:06] Downloading update (384,431 of 399,928 KB)...
[2025-07-27 18:50:07] [2025-07-27 18:50:07] Downloading update (388,607 of 399,928 KB)...
[2025-07-27 18:50:07] [2025-07-27 18:50:07] Downloading update (392,664 of 399,928 KB)...
[2025-07-27 18:50:07] [2025-07-27 18:50:07] Downloading update (396,776 of 399,928 KB)...
[2025-07-27 18:50:07] [2025-07-27 18:50:07] Downloading update (399,542 of 399,928 KB)...
[2025-07-27 18:50:08] [2025-07-27 18:50:08] Downloading update (399,928 of 399,928 KB)...
[2025-07-27 18:50:08] [2025-07-27 18:50:08] Download Complete.
[2025-07-27 18:50:08] [2025-07-27 18:50:08] Saving metrics to disk (/home/emily/.local/share/Steam/package/steam_client_metrics.bin)
[2025-07-27 18:50:08] [2025-07-27 18:50:08] uninstalled manifest found in /home/emily/.local/share/Steam/package/steam_client_ubuntu12 (1).
[2025-07-27 18:50:08] [2025-07-27 18:50:08] Extracting package...
[2025-07-27 18:50:18] [2025-07-27 18:50:18] Installing update...
[2025-07-27 18:50:22] [2025-07-27 18:50:22] Cleaning up...
[2025-07-27 18:50:22] [2025-07-27 18:50:22] Update complete, launching...
[2025-07-27 18:50:22] UpdateUI: skip show logo
[2025-07-27 18:50:22] [2025-07-27 18:50:22] Shutdown
[2025-07-27 18:50:23] 07/27 18:50:23 minidumps folder is set to /tmp/dumps
[2025-07-27 18:50:23] steam.sh[5668]: Restarting Steam by request...
[2025-07-27 18:50:23] steam.sh[5668]: Running Steam on nixos 25.05 64-bit
[2025-07-27 18:50:23] 
[2025-07-27 18:50:23] (zenity:6022): Gdk-WARNING **: 18:50:23.841: vkAcquireNextImageKHR(): A swapchain no longer matches the surface properties exactly, but can still be used to present to the surface successfully. (VK_SUBOPTIMAL_KHR) (1000001003)
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 32-bit libcurl-gnutls.so.4
[2025-07-27 18:50:26] 
[2025-07-27 18:50:26] (zenity:6154): Gdk-WARNING **: 18:50:26.440: vkAcquireNextImageKHR(): A swapchain no longer matches the surface properties exactly, but can still be used to present to the surface successfully. (VK_SUBOPTIMAL_KHR) (1000001003)
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 32-bit libcurl.so.4
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 32-bit libdbusmenu-gtk.so.4
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 32-bit libdbusmenu-glib.so.4
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 32-bit libgtk-x11-2.0.so.0
[2025-07-27 18:50:26] setup.sh[6148]: Forced use of runtime version for 64-bit libcurl-gnutls.so.4
[2025-07-27 18:50:27] setup.sh[6148]: Forced use of runtime version for 64-bit libcurl.so.4
[2025-07-27 18:50:27] steam.sh[5668]: Log already open
[2025-07-27 18:50:27] steam.sh[5668]: Error: You are missing the following 32-bit libraries, and Steam may not run:
[2025-07-27 18:50:27] libc.so.6
[2025-07-27 18:50:29] steam.sh[5668]: Steam client's requirements are satisfied
[2025-07-27 18:50:29] CProcessEnvironmentManager is ready, 6 preallocated environment variables.
[2025-07-27 18:50:29] [2025-07-27 18:50:29] Startup - updater built Jun 28 2025 01:05:05
[2025-07-27 18:50:29] [2025-07-27 18:50:29] Startup - Steam Client launched with: '/home/emily/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
[2025-07-27 18:50:29] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Loading cached metrics from disk (/home/emily/.local/share/Steam/package/steam_client_metrics.bin)
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Using the following download hosts for Public, Realm steamglobal
[2025-07-27 18:50:30] [2025-07-27 18:50:30] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2025-07-27 18:50:30] ProcessMessagesFromChild: failed to read header data from socket - exiting
[2025-07-27 18:50:30] ProcessMessagesFromChild: failed to read header data from socket - exiting07/27 18:50:30 minidumps folder is set to /tmp/dumps
[2025-07-27 18:50:30] [2025-07-27 18:50:30] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:50:30] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:50:30] 
[2025-07-27 18:50:30] CUpdateUILinux: error communicating with child process, detaching: 32
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Verifying installation...
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Verifying file sizes only
[2025-07-27 18:50:30] [2025-07-27 18:50:30] Verification complete
[2025-07-27 18:50:30] UpdateUI: skip show logo
[2025-07-27 18:50:30] 
[2025-07-27 18:50:30] Steam logging initialized: directory: /home/emily/.local/share/Steam/logs
[2025-07-27 18:50:30] 
[2025-07-27 18:50:30] XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf631d830
[2025-07-27 18:50:30] XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf631c000
[2025-07-27 18:50:30] ERROR: unsafe call to unsetenv count:1 var:'DESKTOP_STARTUP_ID'
[2025-07-27 18:50:30] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:30] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:30] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:30] Fontconfig warning: line 5: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
[2025-07-27 18:50:30] Fontconfig error: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 72: non-double matrix element
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 80: saw unknown, expected number
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/10-sub-pixel-none.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/10-yes-antialias.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/11-lcdfilter-default.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/48-spacing.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
[2025-07-27 18:50:30] Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
[2025-07-27 18:50:41] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:41] Steam Runtime Launch Service: starting steam-runtime-launcher-service
[2025-07-27 18:50:41] Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 6952
[2025-07-27 18:50:41] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:41] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:42] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:42] Steam Runtime Launch Service: steam-runtime-launcher-service pid 6952 exited
[2025-07-27 18:50:42] Steam Runtime Launch Service: steam-runtime-launcher-service possible problem, disabling
[2025-07-27 18:50:42] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:43] /bin/sh: symbol lookup error: /bin/sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:50:52] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:02] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:12] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:22] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:32] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:42] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:51:52] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:02] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:13] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:23] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:33] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:41] [2025-07-27 18:52:41] Background update loop checking for update. . .
[2025-07-27 18:52:41] [2025-07-27 18:52:41] Checking for available updates...
[2025-07-27 18:52:41] [2025-07-27 18:52:41] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2025-07-27 18:52:42] src/steamUI/steamuisharedjscontroller.cpp (690) : Failed creating offscreen shared JS context
[2025-07-27 18:52:42] src/steamUI/steamuisharedjscontroller.cpp (690) : Failed creating offscreen shared JS context
[2025-07-27 18:52:42] 07/27 18:52:42 Init: Installing breakpad exception handler for appid(steam)/version(1751405894)/tid(6919)
[2025-07-27 18:52:42] assert_20250727185242_27.dmp[7002]: Uploading dump (out-of-process)
[2025-07-27 18:52:42] /tmp/dumps/assert_20250727185242_27.dmp
[2025-07-27 18:52:42] [2025-07-27 18:52:42] Manifest download: send request
[2025-07-27 18:52:42] [2025-07-27 18:52:42] Manifest download: waiting for download to finish
[2025-07-27 18:52:42] [2025-07-27 18:52:42] Manifest download: finished
[2025-07-27 18:52:42] [2025-07-27 18:52:42] Download skipped: /steam_client_ubuntu12 version 1751405894, installed version 1751405894, existing pending version 0
[2025-07-27 18:52:42] [2025-07-27 18:52:42] Nothing to do
[2025-07-27 18:52:43] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:52:52] reaping pid: 6920 -- sh
[2025-07-27 18:52:53] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:03] reaping pid: 7007 -- sh
[2025-07-27 18:53:03] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:13] reaping pid: 7044 -- sh
[2025-07-27 18:53:13] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:15] assert_20250727185242_27.dmp[7002]: Finished uploading minidump (out-of-process): success = yes
[2025-07-27 18:53:15] assert_20250727185242_27.dmp[7002]: response: CrashID=bp-82595e99-363c-4915-93c3-186fc2250727
[2025-07-27 18:53:15] assert_20250727185242_27.dmp[7002]: file ''/tmp/dumps/assert_20250727185242_27.dmp'', upload yes: ''CrashID=bp-82595e99-363c-4915-93c3-186fc2250727''
[2025-07-27 18:53:24] reaping pid: 7047 -- sh
[2025-07-27 18:53:24] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:34] reaping pid: 7217 -- sh
[2025-07-27 18:53:34] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:44] reaping pid: 7289 -- sh
[2025-07-27 18:53:44] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:53:54] reaping pid: 7398 -- sh
[2025-07-27 18:53:54] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:04] reaping pid: 7806 -- sh
[2025-07-27 18:54:04] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:14] reaping pid: 7840 -- sh
[2025-07-27 18:54:14] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:24] reaping pid: 7849 -- sh
[2025-07-27 18:54:25] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:35] reaping pid: 7850 -- sh
[2025-07-27 18:54:35] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:45] reaping pid: 7875 -- sh
[2025-07-27 18:54:45] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:54:55] reaping pid: 7943 -- sh
[2025-07-27 18:54:55] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:05] reaping pid: 7944 -- sh
[2025-07-27 18:55:05] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:15] reaping pid: 7954 -- sh
[2025-07-27 18:55:15] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:25] reaping pid: 7966 -- sh
[2025-07-27 18:55:26] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:36] reaping pid: 7967 -- sh
[2025-07-27 18:55:36] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:46] reaping pid: 7968 -- sh
[2025-07-27 18:55:46] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:55:56] reaping pid: 7969 -- sh
[2025-07-27 18:55:56] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:06] reaping pid: 7970 -- sh
[2025-07-27 18:56:06] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:16] reaping pid: 7971 -- sh
[2025-07-27 18:56:16] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:26] reaping pid: 7974 -- sh
[2025-07-27 18:56:26] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:37] reaping pid: 7978 -- sh
[2025-07-27 18:56:37] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:47] reaping pid: 7979 -- sh
[2025-07-27 18:56:47] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:56:57] reaping pid: 7980 -- sh
[2025-07-27 18:56:57] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:57:07] reaping pid: 7982 -- sh
[2025-07-27 18:57:07] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
[2025-07-27 18:57:17] reaping pid: 7986 -- sh
[2025-07-27 18:57:17] sh: symbol lookup error: sh: undefined symbol: rl_completion_rewrite_hook
```

### Additional context

I've seen the issue #108163 and tried to uninstall, clean `.steam` and `.local/share/Steam` but it didn't work.

My config is hosted [here](https://gitlab.com/emilyyf/nix). And link to [Steam module](https://gitlab.com/emilyyf/nix/-/blob/324eff469dbd6065155e9cbdbef417e3e1c534ed/modules/gaming/steam.nix).

### System metadata

fetching path input 'path:/nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250724.3ff0e34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emily/.config/nix/nix.conf:/nix/store/jh8bx4dkrdisawqsbhhamz8v371phlqz-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emily/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emily/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/emily/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emily/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j28p25xi1gk0hmp3di44yn3qnh4n42n3-lix-2.93.2/share`
 - nixpkgs: `/nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source`

### Notify maintainers

@Atemu @K900 @mkg20001 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428938
