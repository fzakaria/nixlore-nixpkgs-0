From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hm: init at 18.0
Date: Mon, 15 Sep 2025 15:17:36 +0000
Message-ID: <443186.patch.e938ba4da9c7@nixpkgs.nixlore.dev>
In-Reply-To: <443186@nixpkgs.nixlore.dev>
References: <443186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443186/commits/e938ba4da9c74458ed7734a886fd480526263636
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hm/package.nix | 74 ++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/hm/hm/package.nix

diff --git a/pkgs/by-name/hm/hm/package.nix b/pkgs/by-name/hm/hm/package.nix
new file mode 100644
index 000000000000..4b07d5281eae
--- /dev/null
+++ b/pkgs/by-name/hm/hm/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  gitUpdater,
+  cmake,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hm";
+  version = "18.0";
+
+  src = fetchFromGitLab {
+    domain = "vcgit.hhi.fraunhofer.de";
+    owner = "jvet";
+    repo = "HM";
+    tag = "HM-${finalAttrs.version}";
+    hash = "sha256-zWBwrnCNKi2sIopdu2XQj/7IoTsJQzlcIFNNKM0glDQ=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-building-on-arm.patch";
+      url = "https://vcgit.hhi.fraunhofer.de/jvet/HM/-/commit/fd37cd88f557478b591dc0b9157d027354d82e2f.patch";
+      hash = "sha256-xP54lBvDabc9Dy1UklH2BJH7fUGLTA4sf9WLt7WzoU8=";
+    })
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "HIGH_BITDEPTH" true)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    llvmPackages.openmp
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-Wno-error=array-bounds"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "-Wno-error=bitwise-instead-of-logical"
+      "-Wno-error=missing-braces"
+    ]
+  );
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 -t $out/bin ../bin/umake/*/*/release/*
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "HM-"; };
+  };
+
+  meta = {
+    description = "Reference software for HEVC";
+    homepage = "https://vcgit.hhi.fraunhofer.de/jvet/HM";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+})
