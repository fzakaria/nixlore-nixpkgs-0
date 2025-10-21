From: "PhilipJohnBasile" <PhilipJohnBasile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vecstore: init at 0.0.1
Date: Tue, 21 Oct 2025 16:21:24 +0000
Message-ID: <454253.patch.7f6fcb8cf0b1@nixpkgs.nixlore.dev>
In-Reply-To: <454253@nixpkgs.nixlore.dev>
References: <454253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454253/commits/7f6fcb8cf0b1ed78e3e285008a11ce5726acc82c
X-GitHub-Login: PhilipJohnBasile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vecstore/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ve/vecstore/package.nix

diff --git a/pkgs/by-name/ve/vecstore/package.nix b/pkgs/by-name/ve/vecstore/package.nix
new file mode 100644
index 000000000000..92845cad236d
--- /dev/null
+++ b/pkgs/by-name/ve/vecstore/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, protobuf
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "vecstore";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "PhilipJohnBasile";
+    repo = "vecstore";
+    rev = "v0.0.1";
+    hash = "sha256-fd94c51d68988ae3fe7e50e572978e10fdd5aba267e9a90cd136a0cb561c1412";
+  };
+
+  cargoHash = "sha256-REPLACE_WITH_ACTUAL_CARGO_HASH";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  buildFeatures = [ "server" ];
+
+  # Build only the server binary
+  cargoBuildFlags = [ "--bin" "vecstore-server" ];
+
+  meta = with lib; {
+    description = "Embeddable vector database (alpha) with HNSW search and RAG tooling";
+    homepage = "https://github.com/PhilipJohnBasile/vecstore";
+    license = licenses.mit;
+    maintainers = with maintainers; [ philipjohnbasile ];
+    mainProgram = "vecstore-server";
+    platforms = platforms.unix;
+  };
+}
