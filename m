From: "John Henry Galino" <github@jhgalino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add new package: distrobox-unnixed
Date: Thu, 30 Oct 2025 11:06:22 +0000
Message-ID: <456971.patch.3f6c1fda4bd0@nixpkgs.nixlore.dev>
In-Reply-To: <456971@nixpkgs.nixlore.dev>
References: <456971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456971/commits/3f6c1fda4bd0701109dd60f0dc3c1e5f58f6b80d
X-GitHub-Login: jhgalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 pkgs/by-name/di/distrobox-unnixed/package.nix | 57 +++++++++++++++++++
 .../relative-default-icon.patch               | 26 +++++++++
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/di/distrobox-unnixed/package.nix
 create mode 100644 pkgs/by-name/di/distrobox-unnixed/relative-default-icon.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dc4d53572525..271dcb5b039d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12111,6 +12111,12 @@
     githubId = 547031;
     name = "Johan Herland";
   };
+  jhgalino = {
+    email = "github@jhgalino.com";
+    github = "jhgalino";
+    githubId = 38009312;
+    name = "John Henry Galino";
+  };
   jhh = {
     email = "jeff@j3ff.io";
     github = "jhh";
diff --git a/pkgs/by-name/di/distrobox-unnixed/package.nix b/pkgs/by-name/di/distrobox-unnixed/package.nix
new file mode 100644
index 000000000000..8ec9bbc96255
--- /dev/null
+++ b/pkgs/by-name/di/distrobox-unnixed/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  wget,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "distrobox";
+  version = "1.8.2.0";
+
+  src = fetchFromGitHub {
+    owner = "89luca89";
+    repo = "distrobox";
+    rev = finalAttrs.version;
+    hash = "sha256-uwJD7HsWoQ/LxYL0mSSxMni676qqEnMHndpL01M5ySE=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [
+    # https://github.com/89luca89/distrobox/issues/408
+    ./relative-default-icon.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    ./install -P $out
+
+    runHook postInstall
+  '';
+
+  # https://github.com/89luca89/distrobox/issues/407
+  postFixup = ''
+    wrapProgram "$out/bin/distrobox-generate-entry" \
+      --prefix PATH ":" ${lib.makeBinPath [ wget ]}
+  '';
+
+  meta = with lib; {
+    description = "Wrapper around podman or docker to create and start containers";
+    longDescription = ''
+      Use any linux distribution inside your terminal. Enable both backward and
+      forward compatibility with software and freedom to use whatever distribution
+      you’re more comfortable with. This package removes the /nix mount on the original
+      distrobox package.
+    '';
+    homepage = "https://distrobox.it/";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jhgalino ];
+  };
+})
diff --git a/pkgs/by-name/di/distrobox-unnixed/relative-default-icon.patch b/pkgs/by-name/di/distrobox-unnixed/relative-default-icon.patch
new file mode 100644
index 000000000000..069c2d40d618
--- /dev/null
+++ b/pkgs/by-name/di/distrobox-unnixed/relative-default-icon.patch
@@ -0,0 +1,26 @@
+diff --git a/distrobox-generate-entry b/distrobox-generate-entry
+index 65fcea0..8d57e4e 100755
+--- a/distrobox-generate-entry
++++ b/distrobox-generate-entry
+@@ -51,7 +51,7 @@ container_manager="autodetect"
+ container_name_default="my-distrobox"
+ delete=0
+ icon="auto"
+-icon_default="${XDG_DATA_HOME:-${HOME}/.local/share}/icons/terminal-distrobox-icon.svg"
++icon_default="terminal-distrobox-icon"
+ verbose=0
+ online=0
+ version="1.8.0"
+@@ -335,12 +335,6 @@ if [ "${icon}" = "auto" ]; then
+ 
+ 	icon_url="$(echo "${DISTRO_ICON_MAP}" | grep "${container_distro}:" | cut -d':' -f2-)"
+ 
+-	# Distro not found in our map, fallback to generic icon
+-	if [ -z "${icon_url}" ]; then
+-		icon_url="https://raw.githubusercontent.com/89luca89/distrobox/main/icons/terminal-distrobox-icon.svg"
+-		container_distro="terminal-distrobox-icon"
+-	fi
+-
+ 	if [ -n "${icon_url}" ] && [ "${download}" != "null" ]; then
+ 		icon_extension="${icon_url##*.}"
+ 
