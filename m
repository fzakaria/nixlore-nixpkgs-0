From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/gnunet-messenger-gtk: init
Date: Mon, 25 Aug 2025 13:58:22 +0000
Message-ID: <436788.patch.5a9c1c2f8d1a@nixpkgs.nixlore.dev>
In-Reply-To: <436788@nixpkgs.nixlore.dev>
References: <436788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436788/commits/5a9c1c2f8d1af2025712d163ec7dd89c8dccb050
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnunet-messenger-gtk/package.nix       | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnunet-messenger-gtk/package.nix

diff --git a/pkgs/by-name/gn/gnunet-messenger-gtk/package.nix b/pkgs/by-name/gn/gnunet-messenger-gtk/package.nix
new file mode 100644
index 000000000000..33a48167b7cd
--- /dev/null
+++ b/pkgs/by-name/gn/gnunet-messenger-gtk/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+
+  meson,
+  pkg-config,
+  ninja,
+
+  gnunet,
+  libgnunetchat,
+  libhandy,
+  libnotify,
+  qrencode,
+  gst_all_1,
+  pipewire,
+  libportal-gtk3,
+  gtk3,
+  gtk4,
+  desktop-file-utils,
+  libsodium,
+  libgcrypt,
+  libunistring,
+
+  gnome-characters,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnunet-messenger-gtk";
+  version = "0.10.2";
+
+  src = fetchgit {
+    url = "https://git.gnunet.org/messenger-gtk.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EhmWamlFfyMepp9W+6nvzrxkRHF9BObSomkwS/Qf5Ro=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+
+    gtk3
+    gtk4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gnunet
+    libgnunetchat
+    libhandy
+    libnotify
+    qrencode
+    pipewire
+    libportal-gtk3
+    gtk3
+    gtk4
+    libsodium
+    libgcrypt
+    libunistring.dev
+
+    gnome-characters
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base.dev
+  ]);
+
+  meta = {
+    description = "A GTK based GUI for the Messenger service of GNUnet";
+    homepage = "https://git.gnunet.org/messenger-gtk.git/about/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    teams = with lib.teams; [ ngi ];
+    maintainers = [ lib.maintainers.hustlerone ];
+    mainProgram = "messenger-gtk";
+  };
+})
