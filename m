From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rofi-pass: drop rofi-wayland in favor of rofi
Date: Thu, 04 Sep 2025 15:09:15 +0000
Message-ID: <440189.patch.dd27811d3faa@nixpkgs.nixlore.dev>
In-Reply-To: <440189@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189/commits/dd27811d3faa70f6e58f801df0520f2e78821c03
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/rofi-pass.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
index d861d7fde1a9..4e5bdeb34a14 100644
--- a/pkgs/tools/security/pass/rofi-pass.nix
+++ b/pkgs/tools/security/pass/rofi-pass.nix
@@ -12,13 +12,12 @@
   findutils,
   gawk,
   gnused,
+  rofi,
   # wayland-only deps
-  rofi-wayland,
   pass-wayland,
   wl-clipboard,
   wtype,
   # x11-only deps
-  rofi,
   pass,
   xclip,
   xdotool,
@@ -63,16 +62,15 @@ stdenv.mkDerivation {
       gnused
       libnotify
       pwgen
+      rofi
       util-linux
     ]
     ++ lib.optionals (backend == "x11") [
-      rofi
       (pass.withExtensions (ext: [ ext.pass-otp ]))
       xclip
       xdotool
     ]
     ++ lib.optionals (backend == "wayland") [
-      rofi-wayland
       (pass-wayland.withExtensions (ext: [ ext.pass-otp ]))
       wl-clipboard
       wtype
