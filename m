From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mir_2_15: Unbreak
Date: Wed, 30 Sep 2026 21:19:45 +0000
Message-ID: <568785.patch.293d27135540@nixpkgs.nixlore.dev>
In-Reply-To: <568785@nixpkgs.nixlore.dev>
References: <568785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568785/commits/293d2713554089dd2d817fcb9c08223a65ca8d60
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mir/0402-mir-Missing-headers.patch        | 63 +++++++++++++++++++
 pkgs/servers/mir/common.nix                   |  8 +++
 pkgs/servers/mir/default.nix                  | 24 ++++++-
 3 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/mir/0402-mir-Missing-headers.patch

diff --git a/pkgs/servers/mir/0402-mir-Missing-headers.patch b/pkgs/servers/mir/0402-mir-Missing-headers.patch
new file mode 100644
index 000000000000..236a224e8177
--- /dev/null
+++ b/pkgs/servers/mir/0402-mir-Missing-headers.patch
@@ -0,0 +1,63 @@
+From 186f5415dd9d33f27bf9710fc0ccb9ddb0ea1567 Mon Sep 17 00:00:00 2001
+From: Alan Griffiths <alan@octopull.co.uk>
+Date: Wed, 7 Jan 2026 12:12:07 +0000
+Subject: [PATCH] Missing headers
+
+---
+ include/common/mir/dispatch/dispatchable.h   | 1 +
+ include/wayland/mir/wayland/client.h         | 1 +
+ src/include/server/mir/input/seat_observer.h | 1 +
+ src/include/server/mir/scene/data_exchange.h | 1 +
+ 4 files changed, 4 insertions(+)
+
+diff --git a/include/common/mir/dispatch/dispatchable.h b/include/common/mir/dispatch/dispatchable.h
+index 4c2a74068a..32b90daa5a 100644
+--- a/include/common/mir/dispatch/dispatchable.h
++++ b/include/common/mir/dispatch/dispatchable.h
+@@ -18,6 +18,7 @@
+ #define MIR_DISPATCH_DISPATCHABLE_H_
+ 
+ #include "mir/fd.h"
++#include <cstdint>
+ 
+ namespace mir
+ {
+diff --git a/include/wayland/mir/wayland/client.h b/include/wayland/mir/wayland/client.h
+index c725a9acf4..20a18b91f1 100644
+--- a/include/wayland/mir/wayland/client.h
++++ b/include/wayland/mir/wayland/client.h
+@@ -19,6 +19,7 @@
+ 
+ struct wl_client;
+ 
++#include <cstdint>
+ #include <memory>
+ #include <optional>
+ 
+diff --git a/src/include/server/mir/input/seat_observer.h b/src/include/server/mir/input/seat_observer.h
+index 891cd35564..c9cb582f70 100644
+--- a/src/include/server/mir/input/seat_observer.h
++++ b/src/include/server/mir/input/seat_observer.h
+@@ -18,6 +18,7 @@
+ #ifndef MIR_INPUT_SEAT_OBSERVER_H_
+ #define MIR_INPUT_SEAT_OBSERVER_H_
+ 
++#include <cstdint>
+ #include <string>
+ #include <vector>
+ #include <memory>
+diff --git a/src/include/server/mir/scene/data_exchange.h b/src/include/server/mir/scene/data_exchange.h
+index d6afd7e96a..c1b7734190 100644
+--- a/src/include/server/mir/scene/data_exchange.h
++++ b/src/include/server/mir/scene/data_exchange.h
+@@ -19,6 +19,7 @@
+ 
+ #include "mir/fd.h"
+ 
++#include <cstdint>
+ #include <optional>
+ #include <string>
+ #include <vector>
+-- 
+2.54.0
+
diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 8693a3027011..2aacd67257bd 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation (
       substituteInPlace src/miral/x11_support.cpp \
         --replace-fail '/usr/bin/Xwayland' '${lib.getExe xwayland}'
     ''
+    # MirCookie code needs cstdint header, was previously getting implicitly pulled in
+    + lib.optionalString (lib.strings.versionOlder version "2.17.0") ''
+      sed -i -e '/#define MIR_SERVER_H_/a #include <cstdint>' src/include/server/mir/server.h
+    ''
     + lib.optionalString (lib.strings.versionOlder version "2.18.0") ''
 
       # Fix paths for generating drm-formats
@@ -113,6 +117,10 @@ stdenv.mkDerivation (
     + lib.optionalString (lib.strings.versionOlder version "2.29.0") ''
       substituteInPlace tests/unit-tests/console/test_linux_virtual_terminal.cpp \
         --replace-fail ', nullptr' ', static_cast<void*>(nullptr)'
+    ''
+    # This works as-is on 2.29.0 but fails on 2.15.0, so this header must be getting pulled in from somewhere else...
+    + ''
+      sed -i -e '/#define MIR_SCENE_BASIC_TEXT_INPUT_HUB_H_/a #include <cstdint>' src/server/scene/basic_text_input_hub.h
     '';
 
     strictDeps = true;
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index e3044d42d221..58f4cdf528a4 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -11,7 +11,6 @@ in
   };
 
   mir_2_15 = common {
-    broken = true; # doesn't build with glibc 2.44
     version = "2.15.0";
     pinned = true;
     hash = "sha256-c1+gxzLEtNCjR/mx76O5QElQ8+AO4WsfcG7Wy1+nC6E=";
@@ -128,6 +127,29 @@ in
         ];
         hash = "sha256-UqClQFHzA1th2P7NH67dMJtncw8n/ey9RlPD5Z3VPk0=";
       })
+
+      # Errors with glibc 2.44
+      # Fix some missing headers
+      # Remove when version >= 2.18.0
+      (fetchpatch {
+        name = "0400-mir-Add-missing-headers-to-make-libcxx-happy.patch";
+        url = "https://github.com/canonical/mir/commit/5c0894e932ae9173b6bb276047a6313795b62823.patch";
+        excludes = [
+          "src/platforms/virtual/display.h"
+        ];
+        hash = "sha256-HwL0gteHapFe3y4ksAduAGEGlrfF4oPBvwkBlWs9GpY=";
+      })
+      # Fix -Werror=discarded-qualifiers
+      # Remove when version >= 2.25.0
+      (fetchpatch {
+        name = "0401-mir-Fix-discarded-qualifiers-error-in-xcursor.patch";
+        url = "https://github.com/canonical/mir/commit/129063cb9f0a8c7d069be8be25a6f68460c2eace.patch";
+        hash = "sha256-l4QXhgQjWqeDv2sV5Yy8dlIn7XNSZEvtXKX7bUIAiww=";
+      })
+      # Fix some more missing headers
+      # Remove when version >= 2.26.0
+      # https://github.com/canonical/mir/commit/ae186449fb791c38a63e6f8cb28c0e4b6d5af654 (hunk error)
+      ./0402-mir-Missing-headers.patch
     ];
   };
 }
