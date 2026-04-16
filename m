From: "petalmaya" <rinslolss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add redhood
Date: Thu, 16 Apr 2026 21:11:12 +0000
Message-ID: <510712.patch.9dc572d8ec40@nixpkgs.nixlore.dev>
In-Reply-To: <510712@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712/commits/9dc572d8ec4034e3baa0ca8c5db5df2b9a041a86
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 ++
 pkgs/by-name/se/seamonkey/package.nix | 79 +++++++++++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/se/seamonkey/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c841ad38cbc9..ffe964b2e8c6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22768,6 +22768,11 @@
     githubId = 77415970;
     name = "Redhawk";
   };
+  redhood = {
+     name = "Alice Liddell";
+     github = "petalmaya";
+     githubId = "258934709";
+  };
   redianthus = {
     github = "redianthus";
     githubId = 16472988;
diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
new file mode 100644
index 000000000000..31bef8245030
--- /dev/null
+++ b/pkgs/by-name/se/seamonkey/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk3,
+  gtk2,
+  gdk-pixbuf,
+  dbus-glib,
+  xorg,
+  libpulseaudio,
+  libGL,
+  pango,
+  freetype,
+  fontconfig,
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seamonkey";
+  version = "2.53.23";
+
+  # Upstream requires highly deprecated build tools to compile from source
+  src = fetchurl {
+    url = "https://archive.seamonkey-project.org/releases/${version}/linux-x86_64/en-US/seamonkey-${version}.en-US.linux-x86_64.tar.bz2";
+    sha256 = "1si5vqprq7hgm366db76yziqxcqdvxj675kgxb6lp2ppprl8rlkw";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk2
+    gtk3
+    gdk-pixbuf
+    dbus-glib
+    libpulseaudio
+    libGL
+    pango
+    freetype
+    fontconfig
+    xorg.libXi
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXrender
+    xorg.libXcomposite
+    xorg.libXext
+    xorg.libX11
+    xorg.libXt
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib/seamonkey $out/bin
+    cp -r * $out/lib/seamonkey/
+
+    ln -s $out/lib/seamonkey/seamonkey $out/bin/seamonkey
+
+    wrapProgram $out/bin/seamonkey \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libpulseaudio
+          libGL
+        ]
+      }"
+  '';
+
+  meta = with lib; {
+    description = "The SeaMonkey project is a community effort to deliver production-quality releases of code names previously known as 'Mozilla Application Suite'";
+    homepage = "https://www.seamonkey-project.org/";
+    license = licenses.mpl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.redhood ];
+    mainProgram = "seamonkey";
+  };
+}
