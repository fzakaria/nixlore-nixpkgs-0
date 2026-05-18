From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digidrie: init at 0.3.1
Date: Mon, 18 May 2026 22:29:49 +0000
Message-ID: <521742.patch.71ca5aa78608@nixpkgs.nixlore.dev>
In-Reply-To: <521742@nixpkgs.nixlore.dev>
References: <521742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521742/commits/71ca5aa786081e8b642567e556f7fcb6348e8f1d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digidrie/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/di/digidrie/package.nix

diff --git a/pkgs/by-name/di/digidrie/package.nix b/pkgs/by-name/di/digidrie/package.nix
new file mode 100644
index 000000000000..0fad8cfe3d1e
--- /dev/null
+++ b/pkgs/by-name/di/digidrie/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libGL,
+  libx11,
+  libjack2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "digidrie";
+  version = "0.3.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "magnetophon";
+    repo = "DigiDrie";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-bmytfZ6/V9eoEnj5xLq3Yzlhy0VGEK6utsfS9OCYWd0=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libGL
+    libx11
+    libjack2
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/plugin/dpf";
+
+  postPatch = ''
+    patchShebangs generate-ttl.sh patch/apply.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Monophonic Faust synth with vector synthesis, CZ-style oscillators and macro morphing (DPF: JACK/LV2/VST2/VST3/CLAP)";
+    homepage = "https://github.com/magnetophon/DigiDrie";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "DigiDrie";
+  };
+})
