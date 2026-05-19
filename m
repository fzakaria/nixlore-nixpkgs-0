From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openttd-opensfx: init at 1.0.3
Date: Tue, 19 May 2026 03:13:08 +0000
Message-ID: <521793.patch.551d27ad7d18@nixpkgs.nixlore.dev>
In-Reply-To: <521793@nixpkgs.nixlore.dev>
References: <521793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521793/commits/551d27ad7d182d0e5b543dc13e11f68253262395
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openttd-opensfx: init at 1.0.3

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/op/openttd/opensfx.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd/opensfx.nix

diff --git a/pkgs/by-name/op/openttd/opensfx.nix b/pkgs/by-name/op/openttd/opensfx.nix
new file mode 100644
index 000000000000..eea0c134edfc
--- /dev/null
+++ b/pkgs/by-name/op/openttd/opensfx.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  openttd-nml,
+  python3,
+  coreutils,
+  gnutar,
+  callPackage,
+}:
+
+let
+  catcodec = callPackage ./catcodec.nix { };
+in
+
+stdenv.mkDerivation {
+  pname = "openttd-opensfx";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenSFX";
+    tag = "1.0.3";
+    hash = "sha256-VXxu6LD+TThHMY4PWjDtXTpochiMIch9Ru6G621P60o=";
+  };
+
+  nativeBuildInputs = [
+    openttd-nml
+    python3
+    coreutils
+    gnutar
+    catcodec
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace-fail \
+        'ifneq ("$(shell which $(MD5SUM) 2>/dev/null)","")' \
+        'ifeq (1,1)'
+  '';
+
+  preBuild = ''
+    printf '1.0.3\t20230404\t0\t' > .ottdrev
+  '';
+
+  makeFlags = [
+    "bundle_tar"
+    "PYTHON=python3"
+    "MD5SUM=md5sum"
+    "CP_FLAGS=-rf"
+    "TAR=tar"
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp *.tar $out/
+  '';
+}
