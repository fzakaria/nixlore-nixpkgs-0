From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] astal.brightness: init at 0-unstable-2026-5-16
Date: Sat, 27 Jun 2026 00:33:31 +0000
Message-ID: <535870.patch.b788a1d1de6a@nixpkgs.nixlore.dev>
In-Reply-To: <535870@nixpkgs.nixlore.dev>
References: <535870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535870/commits/b788a1d1de6a3f1f37732809d2bb39b1d77dc0b1
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/default.nix        |  1 +
 .../libraries/astal/modules/brightness.nix          | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/astal/modules/brightness.nix

diff --git a/pkgs/development/libraries/astal/default.nix b/pkgs/development/libraries/astal/default.nix
index 785201c1b710..208c9b6f68ec 100644
--- a/pkgs/development/libraries/astal/default.nix
+++ b/pkgs/development/libraries/astal/default.nix
@@ -9,6 +9,7 @@ self: {
   auth = self.callPackage ./modules/auth.nix { };
   battery = self.callPackage ./modules/battery.nix { };
   bluetooth = self.callPackage ./modules/bluetooth.nix { };
+  brightness = self.callPackage ./modules/brightness.nix { };
   cava = self.callPackage ./modules/cava.nix { };
   gjs = self.callPackage ./modules/gjs.nix { };
   greet = self.callPackage ./modules/greet.nix { };
diff --git a/pkgs/development/libraries/astal/modules/brightness.nix b/pkgs/development/libraries/astal/modules/brightness.nix
new file mode 100644
index 000000000000..2f8d300facf9
--- /dev/null
+++ b/pkgs/development/libraries/astal/modules/brightness.nix
@@ -0,0 +1,13 @@
+{
+  buildAstalModule,
+  json-glib,
+  quarrel,
+}:
+buildAstalModule {
+  name = "brightness";
+  buildInputs = [
+    json-glib
+    quarrel
+  ];
+  meta.description = "Astal module for reading and controlling device brightness";
+}
