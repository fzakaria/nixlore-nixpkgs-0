From: "David Larochette" <david@larochette.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] brother-pe-fuse: init at 0.1.3
Date: Tue, 17 Nov 2026 18:57:48 +0000
Message-ID: <589613.patch.53d31232245b@nixpkgs.nixlore.dev>
In-Reply-To: <589613@nixpkgs.nixlore.dev>
References: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613/commits/53d31232245b7833a4e6784f36491663af5e642a
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF
---
 pkgs/by-name/br/brother-pe-fuse/package.nix | 61 +++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/br/brother-pe-fuse/package.nix

diff --git a/pkgs/by-name/br/brother-pe-fuse/package.nix b/pkgs/by-name/br/brother-pe-fuse/package.nix
new file mode 100644
index 000000000000..47b712ef0dfb
--- /dev/null
+++ b/pkgs/by-name/br/brother-pe-fuse/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  fuse3,
+  brother-pe-core,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brother-pe-fuse";
+  version = "0.1.3";
+
+  src = fetchFromGitLab {
+    owner = "dlarochette";
+    repo = "brother-pe-fuse";
+    tag = finalAttrs.version;
+    hash = "sha256-Yc1AZ5bykzQlLwpFHhzz0KfORf8hfbcMbIrSqSeAAyU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    brother-pe-core
+    fuse3
+  ];
+
+  postPatch = ''
+    patchShebangs --build tests
+  '';
+
+  # The real mount test skips itself (exit code 77) without /dev/fuse, as in the sandbox.
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Brother embroidery card mounted as a read-only folder with generated previews";
+    longDescription = ''
+      Mounts the card inserted in the Brother USB embroidery card writer
+      (04f9:2100), or a saved card image, as a read-only FUSE folder: card
+      information, raw image and, for each design, PES, DST and SVG files and a
+      PNG preview. On NixOS, add brother-pe-core to services.udev.packages for
+      access to the reader.
+    '';
+    homepage = "https://gitlab.com/dlarochette/brother-pe-fuse";
+    changelog = "https://gitlab.com/dlarochette/brother-pe-fuse/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dlarochette ];
+    mainProgram = "brother-pe-fuse";
+    platforms = lib.platforms.linux;
+  };
+})
