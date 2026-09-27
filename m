From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-osk: init at 1.9.0
Date: Sun, 27 Sep 2026 09:32:32 +0000
Message-ID: <567401.patch.1ed03de8ecfa@nixpkgs.nixlore.dev>
In-Reply-To: <567401@nixpkgs.nixlore.dev>
References: <567401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567401/commits/1ed03de8ecfa82ae57511d6628c466a64e886061
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-osk/package.nix | 63 ++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-osk/package.nix

diff --git a/pkgs/by-name/co/cosmic-osk/package.nix b/pkgs/by-name/co/cosmic-osk/package.nix
new file mode 100644
index 000000000000..53a48bacaed4
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-osk/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  just,
+  libcosmicAppHook,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  udev,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "cosmic-osk";
+  version = "1.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-osk";
+    rev = "38e962576f1893e6452d4c273c41149c432191b2";
+    hash = "sha256-9lLzO+s1o3Vj68cEnqE6wnke89ZDargZxlz7vY5VsBk=";
+  };
+
+  cargoHash = "sha256-r5XlNx1GIy4gEiHX9QVYLEufRnuwxe9X4OBbz3tinIo=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    libcosmicAppHook
+    just
+  ];
+  buildInputs = [
+    udev
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
+
+  meta = {
+    homepage = "https://github.com/pop-os/cosmic-osk";
+    description = "On screen keyboard for the COSMIC Desktop Environment";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-osk";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cosmic ];
+  };
+}
