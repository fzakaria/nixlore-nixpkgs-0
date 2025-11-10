From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-keyboard: init at 0.1.0
Date: Mon, 10 Nov 2025 15:07:49 +0000
Message-ID: <460373.patch.63a383659553@nixpkgs.nixlore.dev>
In-Reply-To: <460373@nixpkgs.nixlore.dev>
References: <460373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460373/commits/63a3836595539e78c65b7e8094c6dfece4aeb3f3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                      |  1 +
 pkgs/kde/generated/licenses.json          | 14 ++++++++++
 pkgs/kde/misc/plasma-keyboard/default.nix | 33 +++++++++++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/kde/misc/plasma-keyboard/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 334d409e970d..03436b9bf0e6 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -86,6 +86,7 @@ let
         oxygen-icons = self.callPackage ./misc/oxygen-icons { };
         phonon = self.callPackage ./misc/phonon { };
         phonon-vlc = self.callPackage ./misc/phonon-vlc { };
+        plasma-keyboard = self.callPackage ./misc/plasma-keyboard { };
         plasma-wayland-protocols = self.callPackage ./misc/plasma-wayland-protocols { };
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
diff --git a/pkgs/kde/generated/licenses.json b/pkgs/kde/generated/licenses.json
index b218ff318e9d..be1dfb110e83 100644
--- a/pkgs/kde/generated/licenses.json
+++ b/pkgs/kde/generated/licenses.json
@@ -2716,6 +2716,20 @@
     "LicenseRef-KFQF-Accepted-GPL",
     "LicenseRef-Qt-Commercial"
   ],
+  "plasma-keyboard": [
+    "BSD-2-Clause",
+    "BSD-3-Clause",
+    "CC0-1.0",
+    "FSFAP",
+    "GPL-2.0-only",
+    "GPL-2.0-or-later",
+    "GPL-3.0-only",
+    "GPL-3.0-or-later",
+    "LGPL-2.1-only",
+    "LGPL-3.0-only",
+    "LicenseRef-KDE-Accepted-GPL",
+    "LicenseRef-KDE-Accepted-LGPL"
+  ],
   "plasma-mobile": [
     "Apache-2.0",
     "BSD-2-Clause",
diff --git a/pkgs/kde/misc/plasma-keyboard/default.nix b/pkgs/kde/misc/plasma-keyboard/default.nix
new file mode 100644
index 000000000000..8579e1312c8d
--- /dev/null
+++ b/pkgs/kde/misc/plasma-keyboard/default.nix
@@ -0,0 +1,33 @@
+{
+  mkKdeDerivation,
+  fetchFromGitLab,
+  qtvirtualkeyboard,
+  pkg-config,
+  wayland-protocols,
+}:
+mkKdeDerivation rec {
+  pname = "plasma-keyboard";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma";
+    repo = "plasma-keyboard";
+    tag = "v${version}";
+    hash = "sha256-Bka/tmSZIaQ6ZgWx5lCXKM8tlBUgKUy2Amv2TepdO7s=";
+  };
+
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
+  extraBuildInputs = [
+    qtvirtualkeyboard
+    wayland-protocols
+  ];
+
+  qtWrapperArgs = [
+    # FIXME: fix this upstream? This should probably be XDG_DATA_DIRS
+    "--set QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH /run/current-system/sw/share/hunspell/"
+  ];
+}
