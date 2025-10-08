From: "Michi" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] birdtray: fix cmake 4 compatibility
Date: Wed, 08 Oct 2025 12:23:17 +0000
Message-ID: <449895.patch.5fde4f557fb6@nixpkgs.nixlore.dev>
In-Reply-To: <449895@nixpkgs.nixlore.dev>
References: <449895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449895/commits/5fde4f557fb67e59bcaad68c1a6a5a4ae396c945
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/birdtray/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/birdtray/default.nix b/pkgs/applications/misc/birdtray/default.nix
index ee2d5bc033ef..ce8673ed6c09 100644
--- a/pkgs/applications/misc/birdtray/default.nix
+++ b/pkgs/applications/misc/birdtray/default.nix
@@ -31,6 +31,12 @@ mkDerivation rec {
     qtx11extras
   ];
 
+  cmakeFlags = [
+    # CMake 4 dropped support of versions lower than 3.5,
+    # versions lower than 3.10 are deprecated.
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
   # Wayland support is broken.
   # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
   qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
