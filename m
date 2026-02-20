From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libldac-dec: init at 0.0.2-unstable-2024-11-12
Date: Fri, 20 Feb 2026 15:12:10 +0000
Message-ID: <492490.patch.fb2ffd5b841e@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490/commits/fb2ffd5b841e4d25368a324b3f2f8fd6559020f7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for pipewire
---
 pkgs/by-name/li/libldac-dec/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/li/libldac-dec/package.nix

diff --git a/pkgs/by-name/li/libldac-dec/package.nix b/pkgs/by-name/li/libldac-dec/package.nix
new file mode 100644
index 000000000000..7a8eaf208718
--- /dev/null
+++ b/pkgs/by-name/li/libldac-dec/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "libldac-dec";
+  version = "0.0.2-unstable-2024-11-12";
+
+  src = fetchFromGitHub {
+    owner = "O2C14";
+    repo = "libldac-dec";
+    rev = "8c15f53b97c8322c18cff3fddf6d7129dbd3d349";
+    hash = "sha256-pdeEtQXxL2pd9qTfLOEmPDn3POgo5qxRqbK807WN98s=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # Upstream CMakeLists.txt doesn't have install rules
+  postPatch = ''
+    cat >> CMakeLists.txt <<'EOF'
+    install(TARGETS ldacBT_dec LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR})
+    EOF
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "LDAC decoding library implemented in another way";
+    homepage = "https://github.com/O2C14/libldac-dec";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ qweered ];
+  };
+}
