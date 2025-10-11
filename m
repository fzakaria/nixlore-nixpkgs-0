From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] wstsound: init at 0.3.0-unstable-2025-07-21
Date: Sat, 11 Oct 2025 19:31:21 +0000
Message-ID: <451098.patch.b87fcf0b64df@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098/commits/b87fcf0b64df333a9f6bd8c596e9f79601b907b8
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstsound/package.nix | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ws/wstsound/package.nix

diff --git a/pkgs/by-name/ws/wstsound/package.nix b/pkgs/by-name/ws/wstsound/package.nix
new file mode 100644
index 000000000000..2464faaf69ed
--- /dev/null
+++ b/pkgs/by-name/ws/wstsound/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  gtest,
+  tinycmmc,
+  libmodplug,
+  libogg,
+  libvorbis,
+  mpg123,
+  openal,
+  opusfile,
+  libopus,
+}:
+
+stdenv.mkDerivation {
+  pname = "wstsound";
+  version = "0.3.0-unstable-2025-07-21";
+
+  src = fetchFromGitHub {
+    owner = "WindstilleTeam";
+    repo = "wstsound";
+    rev = "2c7b00dc1af52432185dc28c4ae87c09c9f4f444";
+    sha256 = "sha256-fus1ydypnDDHsQwMkYyZuRikZLbZXLlc/cY8Qol5Hwo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    gtest
+    tinycmmc
+  ];
+  propagatedBuildInputs = [
+    libmodplug
+    libogg
+    libvorbis
+    mpg123
+    openal
+    opusfile
+    libopus
+  ];
+
+  cmakeFlags = [
+    "-DWARNINGS=ON"
+    "-DWERROR=ON"
+    "-DBUILD_TESTS=ON"
+    "-DBUILD_EXTRA=ON"
+  ];
+
+  # Test "openal_info fails"
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "COMMAND openal_info" "COMMAND openal-info"
+  '';
+
+  meta = {
+    description = "Windstille Sound Library";
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.free;
+  };
+}
