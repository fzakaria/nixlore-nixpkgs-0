From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kegs: init at 0.91-unstable-2011-10-18
Date: Tue, 30 Jun 2026 22:50:26 +0000
Message-ID: <537208.patch.6aabf1f20040@nixpkgs.nixlore.dev>
In-Reply-To: <537208@nixpkgs.nixlore.dev>
References: <537208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537208/commits/6aabf1f200400daf0e8de45f211583088c1c5db4
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ke/kegs/package.nix | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ke/kegs/package.nix

diff --git a/pkgs/by-name/ke/kegs/package.nix b/pkgs/by-name/ke/kegs/package.nix
new file mode 100644
index 000000000000..dd9a76aa115c
--- /dev/null
+++ b/pkgs/by-name/ke/kegs/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  libx11,
+  libxext,
+}:
+
+stdenv.mkDerivation {
+  pname = "kegs";
+  version = "0.91-unstable-2011-10-18";
+
+  src = fetchFromGitHub {
+    owner = "aufflick";
+    repo = "kegs";
+    rev = "dc8899440147204b0e4ab99731cc56796eb6fdc3";
+    hash = "sha256-ie+r0hx4DombqZxvaq5FbrwVfOA+i0CjKa8nnV39BCE=";
+  };
+
+  sourceRoot = "source/src";
+
+  nativeBuildInputs = [ perl ];
+
+  buildInputs = [
+    libx11
+    libxext
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    ln -sf vars_x86linux vars
+    substituteInPlace vars_x86linux \
+      --replace-fail "CC = cc" "CC = $CC" \
+      --replace-fail "PERL = perl" "PERL = ${lib.getExe perl}" \
+      --replace-fail "-march=pentium" "" \
+      --replace-fail "XOPTS = -I/usr/X11R6/include" "XOPTS ="
+    substituteInPlace Makefile \
+      --replace-fail "XLIBS = -L/usr/X11R6/lib" "XLIBS =" \
+      --replace-fail "mv xkegs .." ""
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 xkegs "$out/bin/xkegs"
+    install -Dm644 ../README.md "$out/share/doc/kegs/README.md"
+    install -Dm644 ../README.compile.txt "$out/share/doc/kegs/README.compile.txt"
+    install -Dm644 ../README.a2.compatibility.txt "$out/share/doc/kegs/README.a2.compatibility.txt"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Apple IIgs emulator";
+    homepage = "https://github.com/aufflick/kegs";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "xkegs";
+    maintainers = with lib.maintainers; [ kaistarkk ];
+    platforms = lib.platforms.linux;
+    badPlatforms = lib.platforms.bigEndian;
+  };
+}
