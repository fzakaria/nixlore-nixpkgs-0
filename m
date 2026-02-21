From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbase: init at 0.1
Date: Sat, 21 Feb 2026 17:37:10 +0000
Message-ID: <492824.patch.86aa518eeb57@nixpkgs.nixlore.dev>
In-Reply-To: <492824@nixpkgs.nixlore.dev>
References: <492824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492824/commits/86aa518eeb57c1970542b5662eae890a1ee63740
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbase/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbase/package.nix

diff --git a/pkgs/by-name/ne/netbase/package.nix b/pkgs/by-name/ne/netbase/package.nix
new file mode 100644
index 000000000000..7b3fb52f7198
--- /dev/null
+++ b/pkgs/by-name/ne/netbase/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  byacc,
+  clang,
+  llvm,
+  gnumake,
+  bzip2,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netbase";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "littlefly365";
+    repo = "Netbase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/O3pqdYY3Q/ut7P7sbYaivlWJuwhhGmMrMBSPbslV4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    byacc
+    clang
+    llvm
+    gnumake
+  ];
+
+  buildInputs = [
+    bzip2
+    zlib
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/ksh/Makefile \
+      --replace-fail '$(pwd)' '$(CURDIR)'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -f GNUmakefile -j$NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    for dir in build/bin build/sbin build/usr.bin; do
+      if [ -d "$dir" ]; then
+        for prog in "$dir"/*; do
+          [ -f "$prog" ] || continue
+          install -m755 "$prog" "$out/bin/$(basename "$prog")"
+        done
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Port of NetBSD userland utilities";
+    homepage = "https://github.com/littlefly365/Netbase";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    platforms = lib.platforms.linux;
+  };
+})
