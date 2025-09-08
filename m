From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: remove redundant `sed -i` for `libudev.so`
Date: Mon, 08 Sep 2025 19:38:50 +0000
Message-ID: <441286.patch.8a3d72a52507@nixpkgs.nixlore.dev>
In-Reply-To: <441286@nixpkgs.nixlore.dev>
References: <441286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441286/commits/8a3d72a52507f45d72ee167be794080397aec485
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sed is a no-op since [CL 5738848], which reached chromium stable
as part of M129 back in September 2024.

Electron 32, which was based on M128, reached EOL in March 2025.

As such, this can be safely removed without the need of a version
conditional.

[CL 5738848]: https://chromium-review.googlesource.com/c/chromium/src/+/5738848
---
 pkgs/applications/networking/browsers/chromium/common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index af42d74b4214..9b10a955e217 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -686,10 +686,6 @@ let
             '${glibc}/share/locale/'
 
       ''
-      + lib.optionalString systemdSupport ''
-        sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-          device/udev_linux/udev?_loader.cc
-      ''
       + ''
         # Allow to put extensions into the system-path.
         sed -i -e 's,/usr,/run/current-system/sw,' chrome/common/chrome_paths.cc
