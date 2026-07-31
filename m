From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-nsight-systems: init at 2026.3.1.157-3804839
Date: Fri, 31 Jul 2026 13:10:20 +0000
Message-ID: <547752.patch.93fcaa0265a2@nixpkgs.nixlore.dev>
In-Reply-To: <547752@nixpkgs.nixlore.dev>
References: <547752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547752/commits/93fcaa0265a228c0fd755f1205c138a5b095075a
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nv/nvidia-nsight-systems/nsys-ui.patch    | 15 +++++
 .../nv/nvidia-nsight-systems/package.nix      | 59 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvidia-nsight-systems/nsys-ui.patch
 create mode 100644 pkgs/by-name/nv/nvidia-nsight-systems/package.nix

diff --git a/pkgs/by-name/nv/nvidia-nsight-systems/nsys-ui.patch b/pkgs/by-name/nv/nvidia-nsight-systems/nsys-ui.patch
new file mode 100644
index 000000000000..5632f7b0909b
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-nsight-systems/nsys-ui.patch
@@ -0,0 +1,15 @@
+--- nsys-ui.old	2023-12-05 08:47:13.000000000 -0500
++++ nsys-ui	2023-12-05 08:47:37.000000000 -0500
+@@ -12,12 +12,6 @@
+ unset QT_AUTO_SCREEN_SCALE_FACTOR
+ unset QT_ENABLE_HIGHDPI_SCALING
+ 
+-nm -D /lib64/libk5crypto.so.3 2>/dev/null | grep 'U EVP_KDF_ctrl' >/dev/null
+-if [[ ${PIPESTATUS[1]} -eq 0 ]]; then
+-    echo "libk5crypto.so.3 requires EVP_KDF_ctrl. Switching to system OpenSSL libraries" >&2
+-    export LD_PRELOAD=/lib64/libcrypto.so.1.1:/lib64/libssl.so.1.1
+-fi
+-
+ QUADD_STDERR_PATH="/tmp/nsys-ui-stderr.txt"
+ 
+ OPENGL_VERSION_MAJOR=$("$NV_QUADD_PATH" --get-opengl-version 2> $QUADD_STDERR_PATH)
diff --git a/pkgs/by-name/nv/nvidia-nsight-systems/package.nix b/pkgs/by-name/nv/nvidia-nsight-systems/package.nix
new file mode 100644
index 000000000000..ed9109f63c70
--- /dev/null
+++ b/pkgs/by-name/nv/nvidia-nsight-systems/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  nvidia-nsight-compute,
+}:
+let
+  baseVersion = "2026.3";
+  build = "1.157-3804839";
+  hashes = {
+    x86_64-linux = "sha256-zI/Xt9+PatfdSPdN+REIRhCG1bBz9s/RGB3hTCi+Za8=";
+    aarch64-linux = "sha256-JKSu30jPr8tiesbH2b7FwV5lhvKSdfK7/8PIcah8URU=";
+  };
+  version = "${baseVersion}.${build}";
+  platform =
+    {
+      x86_64-linux = "linux";
+      aarch64-linux = "linux-sbsa";
+    }
+    .${stdenv.hostPlatform.system};
+  hash = hashes.${stdenv.hostPlatform.system};
+in
+(nvidia-nsight-compute.nsightBuilder {
+  pname = "nvidia-nsight-systems";
+
+  inherit version hash;
+
+  url = "https://developer.nvidia.com/downloads/assets/tools/secure/nsight-systems/${
+    lib.strings.replaceString "." "_" baseVersion
+  }/NsightSystems-${platform}-public-${version}.run";
+
+  unpackPhase = ''
+    runHook preUnpack
+    # This fails for some non-obvious reason, but it doesn't seem to matter
+    sh ./installer.run --accept --target . --noexec --keep || true
+    runHook postUnpack
+    chmod a-w  ./install-linux.pl
+  '';
+
+  postInstall = ''
+    # Patch nsys-ui so it doesn't LD_PRELOAD things from /lib64
+    (cd $out/opt/host-linux-* && patch < ${./nsys-ui.patch})
+
+    # Collides with other things
+    mkdir -p $out/opt/shared/nvidia-nsight-systems-standalone
+    mv $out/opt/EULA.txt $out/opt/shared/nvidia-nsight-systems-standalone/
+
+    ln -s $out/opt/bin $out/bin
+  '';
+
+  meta = {
+    description = "Nvidia Nsight Systems (standalone version)";
+    homepage = "https://developer.nvidia.com/nsight-systems";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
