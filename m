From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nxdumpclient: init at 1.1.4
Date: Thu, 23 Apr 2026 20:21:53 +0000
Message-ID: <512900.patch.a11ce20ea6cb@nixpkgs.nixlore.dev>
In-Reply-To: <512900@nixpkgs.nixlore.dev>
References: <512900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512900/commits/a11ce20ea6cbf97eea064bc9426e7fdd7d2ec2b9
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxdumpclient/package.nix | 61 ++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/nx/nxdumpclient/package.nix

diff --git a/pkgs/by-name/nx/nxdumpclient/package.nix b/pkgs/by-name/nx/nxdumpclient/package.nix
new file mode 100644
index 000000000000..e7681e524fd7
--- /dev/null
+++ b/pkgs/by-name/nx/nxdumpclient/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vala,
+  meson,
+  ninja,
+  pkg-config,
+  desktop-file-utils,
+  gusb,
+  gtk4,
+  glib,
+  wrapGAppsHook4,
+  blueprint-compiler,
+  libadwaita,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nxdumpclient";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "v1993";
+    repo = "nxdumpclient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6jekESpsV6sDhBh23D7d5/BlGWI1G5SYgWudNvQKzqc=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    wrapGAppsHook4
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    gusb
+    libadwaita
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "libportal" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A client program for dumping over USB with nxdumptool";
+    homepage = "https://github.com/v1993/nxdumpclient";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ranidspace ];
+    mainProgram = "nxdumpclient";
+    platforms = lib.platforms.linux;
+  };
+})
