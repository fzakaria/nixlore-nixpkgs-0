From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] astal.wl: init at 0-unstable-2026-5-16
Date: Sat, 27 Jun 2026 00:33:29 +0000
Message-ID: <535870.patch.195e762bf463@nixpkgs.nixlore.dev>
In-Reply-To: <535870@nixpkgs.nixlore.dev>
References: <535870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535870/commits/195e762bf4631cd1af15042b4a55217ee17c8941
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 2 ++
 pkgs/development/libraries/astal/default.nix          | 1 +
 pkgs/development/libraries/astal/modules/wl.nix       | 9 +++++++++
 3 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/astal/modules/wl.nix

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index 5d81786729bc..198502abbf40 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -12,6 +12,7 @@
   vala,
   wayland,
   wayland-scanner,
+  wl-vapi-gen,
   python3,
 }:
 let
@@ -57,6 +58,7 @@ let
           vala
           wayland
           wayland-scanner
+          wl-vapi-gen
           python3
         ];
 
diff --git a/pkgs/development/libraries/astal/default.nix b/pkgs/development/libraries/astal/default.nix
index d5f5737f1588..785201c1b710 100644
--- a/pkgs/development/libraries/astal/default.nix
+++ b/pkgs/development/libraries/astal/default.nix
@@ -22,4 +22,5 @@ self: {
   river = self.callPackage ./modules/river.nix { };
   tray = self.callPackage ./modules/tray.nix { };
   wireplumber = self.callPackage ./modules/wireplumber.nix { inherit wireplumber; };
+  wl = self.callPackage ./modules/wl.nix { };
 }
diff --git a/pkgs/development/libraries/astal/modules/wl.nix b/pkgs/development/libraries/astal/modules/wl.nix
new file mode 100644
index 000000000000..67b073cf9d1e
--- /dev/null
+++ b/pkgs/development/libraries/astal/modules/wl.nix
@@ -0,0 +1,9 @@
+{
+  buildAstalModule,
+  wl-vapi-gen,
+}:
+buildAstalModule {
+  name = "wl";
+  buildInputs = [ wl-vapi-gen ];
+  meta.description = "Astal module for wayland connection management";
+}
