From: "Sam" <git@samasaur.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaextract: init at 1.2.1
Date: Sun, 05 Jul 2026 03:25:29 +0000
Message-ID: <538565.patch.34b8154afbdd@nixpkgs.nixlore.dev>
In-Reply-To: <538565@nixpkgs.nixlore.dev>
References: <538565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538565/commits/34b8154afbddf15ef56090d9b1dd591bd8d6f6fb
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaextract/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/me/mediaextract/package.nix

diff --git a/pkgs/by-name/me/mediaextract/package.nix b/pkgs/by-name/me/mediaextract/package.nix
new file mode 100644
index 000000000000..369f90e5e8d0
--- /dev/null
+++ b/pkgs/by-name/me/mediaextract/package.nix
@@ -0,0 +1,58 @@
+{
+  fetchFromGitHub,
+  help2man,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mediaextract";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "panzi";
+    repo = "mediaextract";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BTCArtei6bDdEHuVqdQBfTJUZxOw63zdPFXFvWGxcl8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [
+    "CC=cc"
+    "CXX=C++"
+    "PREFIX=$(out)"
+    "TARGET=nix" # ignore special casing in Makefile since cc-wrapper handles it
+  ];
+
+  # Drop shell-out for TARGET in Makefile
+  patchPhase = ''
+    runHook prePatch
+
+    sed -i '2d' Makefile
+
+    runHook postPatch
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    make TARGET=nix builddir
+
+    runHook postConfigure
+  '';
+
+  nativeBuildInputs = [
+    help2man
+  ];
+
+  meta = {
+    description = "Extracts media files (AVI, Ogg, Wave, PNG, ...) that are embedded within other files";
+    homepage = "http://panzi.github.io/mediaextract/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samasaur ];
+    platforms = lib.platforms.all;
+    mainProgram = "mediaextract";
+  };
+})
