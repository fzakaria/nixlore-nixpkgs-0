From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kodi: don't build with cwiid for wiiremote support
Date: Wed, 22 Jul 2026 15:48:01 +0000
Message-ID: <544595.patch.5648ac435198@nixpkgs.nixlore.dev>
In-Reply-To: <544595@nixpkgs.nixlore.dev>
References: <544595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544595/commits/5648ac435198d18cac88b0c9e7eaf097b8aaa4c1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cwiid has been unmaintained for 17 years and depends on gtk2, which we
want to remove. the only thing kodi uses it for is wiiremote support,
and those code paths don't appear to have been touched in kodi other
than cmake changes since 2014. this doesn't seem like a huge loss to
remove.
---
 pkgs/applications/video/kodi/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index cfde2de5ebf7..e430e42397d4 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -106,8 +106,6 @@
   libxdmcp,
   dbusSupport ? true,
   dbus,
-  joystickSupport ? true,
-  cwiid,
   nfsSupport ? true,
   libnfs,
   pulseSupport ? true,
@@ -374,7 +372,6 @@ stdenv.mkDerivation (
       libxfixes
     ]
     ++ lib.optional dbusSupport dbus
-    ++ lib.optional joystickSupport cwiid
     ++ lib.optional nfsSupport libnfs
     ++ lib.optional pulseSupport libpulseaudio
     ++ lib.optional pipewireSupport pipewire
