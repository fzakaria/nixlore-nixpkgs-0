From: "Verantor" <verantor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nautilus-admin-gtk4: init at 1.2.0
Date: Sat, 22 Aug 2026 15:11:31 +0000
Message-ID: <555421.patch.b765b4e0fd39@nixpkgs.nixlore.dev>
In-Reply-To: <555421@nixpkgs.nixlore.dev>
References: <555421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555421/commits/b765b4e0fd394be80101d01f18441c6fb55004ae
X-GitHub-Login: Verantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/nautilus-admin-gtk4/package.nix        | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/na/nautilus-admin-gtk4/package.nix

diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
new file mode 100644
index 000000000000..19e800177944
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gettext,
+  glib,
+  nautilus,
+  nautilus-python,
+  python3,
+  gedit,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nautilus-admin";
+  version = "1.2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MacTavishAO";
+    repo = "nautilus-admin-gtk4";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-UJe9gbMm2Dt4JVJ7GI7DX4+3W5W4WZP4JcJ5iN3e3G4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    nautilus
+    nautilus-python
+    python3
+    gedit
+  ];
+
+  postPatch = ''
+    sed -i 's/cmake_minimum_required(VERSION [0-9.]*)/cmake_minimum_required(VERSION 3.5)/' CMakeLists.txt
+
+    substituteInPlace CMakeLists.txt \
+      --replace "DESTINATION /usr/share" "DESTINATION share"
+  '';
+
+  cmakeFlags = [
+    "-DNAUTILUS_PATH=${nautilus}/bin/nautilus"
+    "-DGEDIT_PATH=${gedit}/bin/gedit"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  meta = with lib; {
+    description = "Extension for Nautilus to do administrative operations";
+    homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ verantor ];
+  };
+})
