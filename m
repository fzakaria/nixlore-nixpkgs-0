From: "Thomas FitzGerald" <tomrfitz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.anki-audio: init at 0.1.0
Date: Sun, 15 Mar 2026 04:52:31 +0000
Message-ID: <499992.patch.d80f5c6b59ce@nixpkgs.nixlore.dev>
In-Reply-To: <499992@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992/commits/d80f5c6b59ce2021b1b9c98a6ebd74cf825b951a
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anki-audio/default.nix     | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/anki-audio/default.nix

diff --git a/pkgs/development/python-modules/anki-audio/default.nix b/pkgs/development/python-modules/anki-audio/default.nix
new file mode 100644
index 000000000000..05badedf8001
--- /dev/null
+++ b/pkgs/development/python-modules/anki-audio/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  hatchling,
+  mpv-unwrapped,
+  lame,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "anki-audio";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ankitects";
+    repo = "anki-bundle-extras";
+    rev = "e83c6e64dcb110ed579fc78afbb4e72bed8fb9e9";
+    hash = "sha256-iOAZ7EytEVpvsrnVFk6bkiU8FWf2Q7tTzJjawZQCW6E=";
+  };
+
+  build-system = [ hatchling ];
+
+  env = {
+    ANKI_AUDIO_TARGET_OS = "darwin";
+    ANKI_AUDIO_TARGET_ARCH = stdenv.hostPlatform.darwinArch;
+  };
+
+  preBuild =
+    let
+      archDir = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
+    in
+    ''
+      mkdir -p mac/${archDir}/dist/audio/Resources
+      ln -s ${lib.getExe mpv-unwrapped} ${lib.getExe lame} mac/${archDir}/dist/audio/Resources/
+    '';
+
+  pythonImportsCheck = [ "anki_audio" ];
+
+  meta = {
+    description = "Audio binaries (mpv, lame) for Anki";
+    homepage = "https://github.com/ankitects/anki-bundle-extras";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      euank
+      junestepp
+      oxij
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef4b99013cf6..93ab040a9b82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -758,6 +758,8 @@ self: super: with self; {
 
   anitopy = callPackage ../development/python-modules/anitopy { };
 
+  anki-audio = callPackage ../development/python-modules/anki-audio { };
+
   anndata = callPackage ../development/python-modules/anndata { };
 
   annexremote = callPackage ../development/python-modules/annexremote { };
