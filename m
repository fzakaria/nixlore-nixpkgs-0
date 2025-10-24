From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: set withWayland to isLinux
Date: Fri, 24 Oct 2025 08:55:17 +0000
Message-ID: <455171.patch.71917616d153@nixpkgs.nixlore.dev>
In-Reply-To: <455171@nixpkgs.nixlore.dev>
References: <455171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455171/commits/71917616d15361027d8604cde14356534242ea25
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index ab35d1906f73..5bb45c77030c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -79,7 +79,7 @@
   gtk3,
   withLibinput ? false,
   libinput,
-  withWayland ? lib.meta.availableOn stdenv.hostPlatform wayland,
+  withWayland ? stdenv.hostPlatform.isLinux,
   wayland,
   wayland-scanner,
   # options
