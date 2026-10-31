From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schroeder@limbus-medtec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vt: init at unstable-c6bd159
Date: Sat, 31 Oct 2026 07:43:38 +0000
Message-ID: <581291.patch.ae9856d09ac8@nixpkgs.nixlore.dev>
In-Reply-To: <581291@nixpkgs.nixlore.dev>
References: <581291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581291/commits/ae9856d09ac82df949c8a2771ae3f68459906dcf
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vt/package.nix | 61 ++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/vt/vt/package.nix

diff --git a/pkgs/by-name/vt/vt/package.nix b/pkgs/by-name/vt/vt/package.nix
new file mode 100644
index 000000000000..3def839a8eba
--- /dev/null
+++ b/pkgs/by-name/vt/vt/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  bzip2,
+  curl,
+  fetchFromGitHub,
+  xz,
+  zlib,
+}:
+let
+
+  src = fetchFromGitHub {
+    owner = "atks";
+    repo = "vt";
+    rev = "c6bd1591a23a1d116d52834a627c00bbf7ed4a64";
+    hash = "sha256-Y9Tq/kB8GpWAeCQyFm86bFTs5pEZtBp7LLjzmTMUPoU=";
+    fetchSubmodules = true;
+  };
+  version = "unstable-${lib.substring 0 7 src.rev}";
+in
+
+stdenv.mkDerivation {
+  pname = "vt";
+
+  inherit src version;
+
+  dontConfigure = true;
+
+  postPatch = ''
+    echo '#define HTSCODECS_VERSION_TEXT "${version}"' > lib/htslib/htscodecs/htscodecs/version.h
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoconf ];
+
+  buildInputs = [
+    zlib
+    bzip2
+    xz
+    curl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 vt $out/bin/vt
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool set for short variant discovery in genetic sequence data";
+    homepage = "https://github.com/atks/vt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rollf ];
+    mainProgram = "vt";
+    platforms = lib.platforms.linux;
+  };
+}
