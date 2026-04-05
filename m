From: "vrm" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kloak: init at 0.7.8-1
Date: Sun, 05 Apr 2026 20:34:29 +0000
Message-ID: <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
In-Reply-To: <507060@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060/commits/3460741a4c5fe041b478f280f6a990215b7ff0b8
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kloak/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/kl/kloak/package.nix

diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
new file mode 100644
index 000000000000..59b2c18c2e5f
--- /dev/null
+++ b/pkgs/by-name/kl/kloak/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  which,
+  wayland-scanner,
+  ronn,
+  installShellFiles,
+  libevdev,
+  libsodium,
+  libinput,
+  wayland,
+  libxkbcommon,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kloak";
+  version = "0.7.8-1";
+
+  src = fetchFromGitHub {
+    owner = "Whonix";
+    repo = "kloak";
+    tag = finalAttrs.version;
+    hash = "sha256-V9t7fQ3K5OIWKhvFiX5Hsf0WzAQUWiZojgbjc38Z1Nk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+    wayland-scanner
+    ronn
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libevdev
+    libsodium
+    libinput
+    wayland
+    libxkbcommon
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D kloak $out/bin/kloak
+
+    ronn --roff man/kloak.8.ronn
+    installManPage man/kloak.8
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Privacy tool for anonymizing keyboard and mouse use";
+    homepage = "https://github.com/Whonix/kloak";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sotormd ];
+    mainProgram = "kloak";
+    platforms = lib.platforms.linux;
+  };
+})
