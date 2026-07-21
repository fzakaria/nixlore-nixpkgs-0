From: "phga" <phga@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidginPackages.pidgin-libnotify: init at 0.14.1
Date: Tue, 21 Jul 2026 18:14:16 +0000
Message-ID: <544300.patch.0eda3a3bc65a@nixpkgs.nixlore.dev>
In-Reply-To: <544300@nixpkgs.nixlore.dev>
References: <544300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544300/commits/0eda3a3bc65a0f19edf9fccbac5cccc3c7fed677
X-GitHub-Login: qhga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/default.nix         |  2 +
 .../pidgin-libnotify/default.nix              | 42 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-libnotify/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index e8ec34c01f10..49468ce6c124 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -30,6 +30,8 @@ lib.makeScope newScope (
 
     pidgin-xmpp-receipts = callPackage ./pidgin-xmpp-receipts { };
 
+    pidgin-libnotify = callPackage ./pidgin-libnotify { };
+
     pidgin-otr = callPackage ./otr { };
 
     pidgin-osd = callPackage ./pidgin-osd { };
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-libnotify/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-libnotify/default.nix
new file mode 100644
index 000000000000..d7e0a1746643
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-libnotify/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libotr,
+  pidgin,
+  intltool,
+  fetchFromGitHub,
+  libnotify,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pidgin-libnotify";
+  version = "0.14.1";
+  src = fetchFromGitHub {
+    owner = "qhga";
+    repo = "pidgin-libnotify";
+    rev = version;
+    sha256 = "sha256-orKYYCa+382Ha5IuYOfBUVPUJZk1l4eQCEFDdR/WPTM=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+  ];
+
+  buildInputs = [
+    pidgin
+    libnotify
+  ];
+
+  makeFlags = [
+    "gddir=${placeholder "out"}/lib/purple-2"
+  ];
+
+  meta = {
+    homepage = "https://github.com/qhga/pidgin-libnotify";
+    description = "Plugin for Pidgin 2.x which implements libnotify notification support";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
