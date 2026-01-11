From: "Anonymous" <anonymous@email.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlperf-client: init at 1.5.0
Date: Sun, 11 Jan 2026 10:22:41 +0000
Message-ID: <478978.patch.721f1442714c@nixpkgs.nixlore.dev>
In-Reply-To: <478978@nixpkgs.nixlore.dev>
References: <478978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478978/commits/721f1442714c8865ae6a2d68b05d067d9b0c981c
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlperf-client/package.nix | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ml/mlperf-client/package.nix

diff --git a/pkgs/by-name/ml/mlperf-client/package.nix b/pkgs/by-name/ml/mlperf-client/package.nix
new file mode 100644
index 000000000000..752e0458ad52
--- /dev/null
+++ b/pkgs/by-name/ml/mlperf-client/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  makeWrapper,
+  zlib,
+  openssl,
+  cacert,
+  curl,
+  libuuid,
+  numactl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mlperf-client";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/mlcommons/mlperf_client/releases/download/v${version}/mlperf-client-1.5.0-8665cb1-ubuntu-24.04.zip";
+    sha256 = "0b4785e4bdaedf969440036abc7b29faf9513c5c14e1fb201c5ee623c9ac952f";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    zlib
+    openssl
+    curl
+    libuuid
+    numactl
+    stdenv.cc.cc.lib # libgcc_s.so.1, libstdc++.so.6
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/mlperf-client
+
+    #
+    install -m755 mlperf-linux $out/bin/mlperf-client
+
+    #
+    cp -r Llama3.1 phi3.5 extended EULA $out/share/mlperf-client/
+
+    # Создаем wrapper
+    makeWrapper $out/bin/mlperf-client $out/bin/mlperf-client \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
+      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      --set SSL_CERT_DIR "${cacert}/etc/ssl/certs"
+  '';
+
+  meta = with lib; {
+    description = "MLPerf Client benchmark for ML inference on client devices";
+    homepage = "https://github.com/mlcommons/mlperf_client";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+  };
+}
