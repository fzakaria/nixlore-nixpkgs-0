From: "David Larochette" <david@larochette.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] inkscape-extensions.brother-pe: init at 0.1.2
Date: Tue, 17 Nov 2026 18:57:50 +0000
Message-ID: <589613.patch.df3068bbf4fd@nixpkgs.nixlore.dev>
In-Reply-To: <589613@nixpkgs.nixlore.dev>
References: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613/commits/df3068bbf4fdb44bc043a47bef5ec636f4157605
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF
---
 .../graphics/inkscape/extensions.nix          |  1 +
 .../extensions/brother-pe/default.nix         | 61 +++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/graphics/inkscape/extensions/brother-pe/default.nix

diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index a5414c9f8dbf..809875458be9 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -10,6 +10,7 @@
 
 {
   applytransforms = callPackage ./extensions/applytransforms { };
+  brother-pe = callPackage ./extensions/brother-pe { };
 
   hexmap = stdenv.mkDerivation (finalAttrs: {
     pname = "hexmap";
diff --git a/pkgs/applications/graphics/inkscape/extensions/brother-pe/default.nix b/pkgs/applications/graphics/inkscape/extensions/brother-pe/default.nix
new file mode 100644
index 000000000000..8c9ca7706160
--- /dev/null
+++ b/pkgs/applications/graphics/inkscape/extensions/brother-pe/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  python3,
+  brother-pe-cli,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "inkscape-brother-pe";
+  version = "0.1.2";
+
+  src = fetchFromGitLab {
+    owner = "dlarochette";
+    repo = "brother-pe-inkstitch";
+    tag = finalAttrs.version;
+    hash = "sha256-NMtgk15GFAhyr5oudRe2S4VFbW5Rh1LxdSglTrR+8W4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # brother-pe by store path; BROTHER_PE_BIN still takes precedence.
+  postPatch = ''
+    substituteInPlace extension/brother_pe_card.py \
+      --replace-fail 'shutil.which("brother-pe")' '"${lib.getExe brother-pe-cli}"'
+  '';
+
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ (python3.withPackages (ps: [ ps.inkex ])) ];
+
+  checkPhase = ''
+    runHook preCheck
+    HOME=$TMPDIR python3 tests/test_extension.py ${lib.getExe brother-pe-cli}
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Inkscape extension to write Ink/Stitch designs to Brother embroidery cards";
+    longDescription = ''
+      Extensions > Brother PE exports the current document to PES with
+      Ink/Stitch, then writes it to a Brother embroidery memory card with the
+      USB card writer (04f9:2100), adds it to the designs already on the card,
+      composes a card image or saves the PES file. Use it together with
+      inkscape-extensions.inkstitch.
+    '';
+    homepage = "https://gitlab.com/dlarochette/brother-pe-inkstitch";
+    changelog = "https://gitlab.com/dlarochette/brother-pe-inkstitch/-/releases/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dlarochette ];
+    platforms = lib.platforms.linux;
+  };
+})
