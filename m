From: "hydrafog" <surfinwave@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kloak: init at 0.5.6-1
Date: Wed, 29 Oct 2025 12:04:01 +0000
Message-ID: <456709.patch.e628e668d6c1@nixpkgs.nixlore.dev>
In-Reply-To: <456709@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709/commits/e628e668d6c1116ba151ca1c3535373822984fc6
X-GitHub-Login: hydrafog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kloak/package.nix | 64 +++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100755 pkgs/by-name/kl/kloak/package.nix

diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
new file mode 100755
index 000000000000..58a9533c4e5e
--- /dev/null
+++ b/pkgs/by-name/kl/kloak/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libevdev,
+  libinput,
+  libxkbcommon,
+  wayland,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kloak";
+  version = "0.5.6-1";
+
+  src = fetchFromGitHub {
+    owner = "Whonix";
+    repo = "kloak";
+    tag = version;
+    hash = "sha256-ddSfEnEp7E+hZTrYXghv1Tf/u6dbx4pp/cUOS6Ksje0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libevdev
+    libinput
+    libxkbcommon
+    wayland
+  ];
+
+  # Skip the pkg-config check in the Makefile since we know it's available
+  preBuild = ''
+    # The Makefile uses 'which' to check for pkg-config, but we don't need this check
+    # since Nix guarantees pkg-config is available via nativeBuildInputs
+    substituteInPlace Makefile \
+      --replace-fail 'ifeq (, $(shell which $(PKG_CONFIG)))' 'ifeq (, )' \
+      --replace-fail '$(error pkg-config not installed!)' ""
+  '';
+
+  installFlags = [
+    "prefix=$(out)"
+    "apparmor_dir=$(out)/etc/apparmor.d"
+  ];
+
+  meta = {
+    description = "Keystroke-level online anonymization kernel that obfuscates typing behavior";
+    longDescription = ''
+      kloak is a privacy tool that makes keystroke biometrics less effective.
+      This is accomplished by obfuscating the time intervals between key press
+      and release events, which are typically used to identify users based on
+      their typing behavior.
+    '';
+    homepage = "https://github.com/Whonix/kloak";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hydrafog ];
+    mainProgram = "kloak";
+    platforms = lib.platforms.linux;
+  };
+}
