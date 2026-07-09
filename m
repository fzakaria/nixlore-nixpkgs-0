From: "Stefan Lendl" <s@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: pin wfica's EGL/GTK backend to X11 to fix Wayland startup segfault
Date: Thu, 09 Jul 2026 20:46:11 +0000
Message-ID: <540103.patch.bce91d0f38a8@nixpkgs.nixlore.dev>
In-Reply-To: <540103@nixpkgs.nixlore.dev>
References: <540103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540103/commits/bce91d0f38a8f6789ecf422fc4067678209243f7
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/citrix-workspace/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index b9fb58c0cc6d..583e8368fd9a 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -280,6 +280,15 @@ stdenv.mkDerivation rec {
             ''--set LD_PRELOAD "${libredirect}/lib/libredirect.so ${lib.getLib pcsclite}/lib/libpcsclite.so"''
             ''--set NIX_REDIRECTS "/usr/share/zoneinfo=${tzdata}/share/zoneinfo:/etc/zoneinfo=${tzdata}/share/zoneinfo:/etc/timezone=$ICAInstDir/timezone"''
           ]
+          ++ lib.optionals (isWfica program) [
+            # wfica is an X11 client (it runs under XWayland). On a Wayland
+            # session Mesa's EGL loader otherwise auto-selects the Wayland
+            # platform for wfica's startup OpenGL probe and segfaults in
+            # wl_proxy_create_wrapper; pin the client to X11 (user-overridable).
+            # See https://github.com/NixOS/nixpkgs/issues/540102
+            "--set-default GDK_BACKEND x11"
+            "--set-default EGL_PLATFORM x11"
+          ]
         );
 
       wrap = program: ''
