From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] kdePackages.qrtfreader: init at 1.0.0
Date: Thu, 10 Dec 2026 17:36:19 +0000
Message-ID: <600436.patch.0976066145c2@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/0976066145c2014a12aac55e0f9e40b4240271b3
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                 |  1 +
 pkgs/kde/misc/qrtfreader/default.nix | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/kde/misc/qrtfreader/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index ba2851b01f41..8b1300b9493c 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -91,6 +91,7 @@ let
         plasma-wayland-protocols = self.callPackage ./misc/plasma-wayland-protocols { };
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
+        qrtfreader = self.callPackage ./misc/qrtfreader { };
 
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
diff --git a/pkgs/kde/misc/qrtfreader/default.nix b/pkgs/kde/misc/qrtfreader/default.nix
new file mode 100644
index 000000000000..35e5b5a1ee81
--- /dev/null
+++ b/pkgs/kde/misc/qrtfreader/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+}:
+mkKdeDerivation rec {
+  pname = "qrtfreader";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/qrtfreader/qrtfreader-${version}.tar.xz";
+    hash = "sha256-J05vvogsnuju/6wVgbG0rqfNJsJ7JB7sC+pSJm/pbyU=";
+  };
+
+  meta.license = with lib.licenses; [
+    bsd2
+    cc-by-sa-40
+    cc0
+    lgpl21Plus
+  ];
+}
