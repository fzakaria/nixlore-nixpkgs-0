From: "David Larochette" <david@larochette.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] brother-pe-cli: init at 0.4.2
Date: Tue, 17 Nov 2026 18:57:47 +0000
Message-ID: <589613.patch.6d7ae431ffcf@nixpkgs.nixlore.dev>
In-Reply-To: <589613@nixpkgs.nixlore.dev>
References: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613/commits/6d7ae431ffcf92c404257ae5dc8d95b94d679c35
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF
---
 pkgs/by-name/br/brother-pe-cli/package.nix | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/br/brother-pe-cli/package.nix

diff --git a/pkgs/by-name/br/brother-pe-cli/package.nix b/pkgs/by-name/br/brother-pe-cli/package.nix
new file mode 100644
index 000000000000..81c52c7d1c64
--- /dev/null
+++ b/pkgs/by-name/br/brother-pe-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  python3,
+  brother-pe-core,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "brother-pe-cli";
+  version = "0.4.2";
+
+  src = fetchFromGitLab {
+    owner = "dlarochette";
+    repo = "brother-pe-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-63VoIzoQgTS8sa92slIJXIhr3FleHip4rpiWFlRxfi0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ brother-pe-core ];
+
+  postPatch = ''
+    patchShebangs --build tests
+  '';
+
+  # The thumbnailer daemon does not necessarily have the command in its PATH.
+  postInstall = ''
+    substituteInPlace $out/share/thumbnailers/brother-pe.thumbnailer \
+      --replace-fail "TryExec=brother-pe" "TryExec=$out/bin/brother-pe" \
+      --replace-fail "Exec=brother-pe " "Exec=$out/bin/brother-pe "
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ python3 ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for Brother embroidery cards and designs";
+    longDescription = ''
+      The brother-pe command drives the Brother USB embroidery card writer
+      (04f9:2100): read, back up, restore, compose and write Brother embroidery
+      memory cards. It also converts designs between PES, PEC, DST, EXP, JEF,
+      VP3, XXX and G-code, streams G-code to GRBL or Marlin embroidery machines
+      and provides a freedesktop thumbnailer for these formats. On NixOS, add
+      brother-pe-core to services.udev.packages for access to the reader.
+    '';
+    homepage = "https://gitlab.com/dlarochette/brother-pe-cli";
+    changelog = "https://gitlab.com/dlarochette/brother-pe-cli/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dlarochette ];
+    mainProgram = "brother-pe";
+    platforms = lib.platforms.linux;
+  };
+})
