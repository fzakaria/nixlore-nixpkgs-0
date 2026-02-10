From: "Verantor" <verantor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nautilus-admin-gtk4: init at 1.2.0
Date: Tue, 10 Feb 2026 13:50:07 +0000
Message-ID: <489094.patch.20a6d7026920@nixpkgs.nixlore.dev>
In-Reply-To: <489094@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094/commits/20a6d702692026abe2abea8a260f74c478d9e362
X-GitHub-Login: Verantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/nautilus-admin-gtk4/package.nix        | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/na/nautilus-admin-gtk4/package.nix

diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
new file mode 100644
index 000000000000..413e7a5763f7
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
@@ -0,0 +1,59 @@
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
+    maintainers = [ ];
+  };
+})
