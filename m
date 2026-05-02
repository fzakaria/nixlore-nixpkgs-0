From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfeed2: init at 0.2.3
Date: Sat, 02 May 2026 13:47:41 +0000
Message-ID: <515872.patch.bd279b02423d@nixpkgs.nixlore.dev>
In-Reply-To: <515872@nixpkgs.nixlore.dev>
References: <515872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515872/commits/bd279b02423db6c092a01c00ce6fee28bd5cd9d0
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfeed2/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/el/elfeed2/package.nix

diff --git a/pkgs/by-name/el/elfeed2/package.nix b/pkgs/by-name/el/elfeed2/package.nix
new file mode 100644
index 000000000000..629919fe1961
--- /dev/null
+++ b/pkgs/by-name/el/elfeed2/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  httplib,
+  openssl,
+  pugixml,
+  sqlite,
+  wxwidgets_3_2,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "elfeed2";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "skeeto";
+    repo = "elfeed2";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tc5gTKNpjl4v4XqBZeWYxVidV6U7hKW5KeD3PBE5iV0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    httplib
+    openssl
+    pugixml
+    sqlite
+    wxwidgets_3_2
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DDEPS=LOCAL"
+    "-DwxWidgets_CONFIG_EXECUTABLE=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mv $out/elfeed2 $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "The Elfeed feed reader experience without Emacs";
+    homepage = "https://github.com/skeeto/elfeed2";
+    changelog = "https://github.com/skeeto/elfeed2/releases/tag/${finalAttrs.version}";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [
+      dywedir
+    ];
+    platforms = platforms.all;
+  };
+})
