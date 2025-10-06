From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] awesome: Backport fix for GLib 2.86
Date: Mon, 06 Oct 2025 10:58:45 +0000
Message-ID: <449097.patch.2e8b87a1410e@nixpkgs.nixlore.dev>
In-Reply-To: <449097@nixpkgs.nixlore.dev>
References: <449097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449097/commits/2e8b87a1410ead26e33c4fabdd778b8d65d1c34e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/awesome/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index d5eacb64857a..8988fe5569c3 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -70,6 +70,14 @@ stdenv.mkDerivation rec {
       url = "https://github.com/awesomeWM/awesome/commit/d256d9055095f27a33696e0aeda4ee20ed4fb1a0.patch";
       sha256 = "1n3y4wnjra8blss7642jgpxnm9n92zhhjj541bb9i60m4b7bgfzz";
     })
+
+    # lib, tests: use GioUnix to use platform-specific Gio classes
+    # https://github.com/awesomeWM/awesome/pull/4022
+    (fetchpatch {
+      name = "glib-2.86.0.patch";
+      url = "https://github.com/void-linux/void-packages/raw/933b305b313a2c7d971d746835deb9f49b652204/srcpkgs/awesome/patches/glib-2.86.0.patch";
+      hash = "sha256-qVzD8O34sULcV6S4daDUBPnxVDd8T6ZyLOE+gYxCmf0=";
+    })
   ];
 
   # Fix build with CMake 4
