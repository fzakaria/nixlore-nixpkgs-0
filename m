From: "Jakub Szturomski" <szturomski@jakub.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libtatsu: init at 1.0.5
Date: Thu, 21 Aug 2025 13:29:26 +0000
Message-ID: <435575.patch.9e871d5514aa@nixpkgs.nixlore.dev>
In-Reply-To: <435575@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575/commits/9e871d5514aaeede9e56602f339503c265d76769
X-GitHub-Login: nxm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/libtatsu/package.nix

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
new file mode 100644
index 000000000000..afaf472b87cf
--- /dev/null
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libplist,
+  libimobiledevice-glue,
+  curl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtatsu";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libtatsu";
+    tag = finalAttrs.version;
+    hash = "sha256-vf4xBTTGDJCTj4TMLOhojjAfzSbkx+ogGBnf+UeumG0=";
+  };
+
+  preAutoreconf = ''
+    echo ${finalAttrs.version} > .tarball-version
+    export PACKAGE_VERSION=${finalAttrs.version}
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libplist
+    libimobiledevice-glue
+    curl
+  ];
+
+  meta = {
+    description = "Library handling the communication with Apple's Tatsu Signing Server (TSS)";
+    homepage = "https://github.com/libimobiledevice/libtatsu";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nxm ];
+  };
+})
