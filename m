From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kdePackages.qrtfreader: init at 1.0.0
Date: Thu, 10 Dec 2026 14:12:58 +0000
Message-ID: <600359.patch.5cc99cd4642e@nixpkgs.nixlore.dev>
In-Reply-To: <600359@nixpkgs.nixlore.dev>
References: <600359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600359/commits/5cc99cd4642e140196c756d0dc4d24807b453eed
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                 |  1 +
 pkgs/kde/misc/qrtfreader/default.nix | 13 +++++++++++++
 2 files changed, 14 insertions(+)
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
index 000000000000..230de18c1212
--- /dev/null
+++ b/pkgs/kde/misc/qrtfreader/default.nix
@@ -0,0 +1,13 @@
+{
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
+}
