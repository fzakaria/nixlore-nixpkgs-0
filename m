From: "Anonymous" <anonymous@email.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] text-embeddings-inference: init at 1.8.3
Date: Sun, 11 Jan 2026 10:14:40 +0000
Message-ID: <478974.patch.2aa96006662a@nixpkgs.nixlore.dev>
In-Reply-To: <478974@nixpkgs.nixlore.dev>
References: <478974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478974/commits/2aa96006662a98859faa35ef7c065c84194466da
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/text-embeddings-inference/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/te/text-embeddings-inference/package.nix

diff --git a/pkgs/by-name/te/text-embeddings-inference/package.nix b/pkgs/by-name/te/text-embeddings-inference/package.nix
new file mode 100644
index 000000000000..be2738f30678
--- /dev/null
+++ b/pkgs/by-name/te/text-embeddings-inference/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  protobuf,
+  cmake,
+  onnxruntime,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "text-embeddings-inference";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "text-embeddings-inference";
+    rev = "v${version}";
+    hash = "sha256-Z6dNThzIHCKbiuyGTbvhZ9Wc2cbsxEp4nRTAOUqbuow=";
+  };
+
+  cargoHash = "sha256-9DOPHt6SoCTJpKRujDBr8vBvFT+YHA3hHFsLW2EOcxc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    protobuf
+  ];
+
+  buildInputs = [
+    openssl
+    onnxruntime
+  ];
+
+  PROTOC = "${protobuf}/bin/protoc";
+  ORT_LIB_LOCATION = "${onnxruntime}/lib";
+  ORT_SKIP_DOWNLOAD = "1";
+
+  cargoBuildFlags = [
+    "--features"
+    "candle"
+  ];
+
+  #
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A blazing fast inference solution for text embeddings models";
+    homepage = "https://github.com/huggingface/text-embeddings-inference";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
