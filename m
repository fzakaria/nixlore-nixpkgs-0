From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] golem: move env variable(s) into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:08:28 +0000
Message-ID: <492178.patch.255e4819a0c0@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/255e4819a0c097577d27f1de66d918c2c83eb00c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index 527d1d69ea48..0ba5fff942db 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -43,12 +43,14 @@ rustPlatform.buildRustPackage rec {
     (lib.getDev openssl)
   ];
 
-  # Required for golem-wasm-rpc's build.rs to find the required protobuf files
-  # https://github.com/golemcloud/wasm-rpc/blob/v1.0.6/wasm-rpc/build.rs#L7
-  GOLEM_WASM_AST_ROOT = "../golem-wasm-ast-1.1.0";
-  # Required for golem-examples's build.rs to find the required Wasm Interface Type (WIT) files
-  # https://github.com/golemcloud/golem-examples/blob/v1.0.6/build.rs#L9
-  GOLEM_WIT_ROOT = "../golem-wit-1.1.0";
+  env = {
+    # Required for golem-wasm-rpc's build.rs to find the required protobuf files
+    # https://github.com/golemcloud/wasm-rpc/blob/v1.0.6/wasm-rpc/build.rs#L7
+    GOLEM_WASM_AST_ROOT = "../golem-wasm-ast-1.1.0";
+    # Required for golem-examples's build.rs to find the required Wasm Interface Type (WIT) files
+    # https://github.com/golemcloud/golem-examples/blob/v1.0.6/build.rs#L9
+    GOLEM_WIT_ROOT = "../golem-wit-1.1.0";
+  };
 
   cargoHash = "sha256-zf/L7aNsfQXCdGpzvBZxgoatAGB92bvIuj59jANrXIc=";
 
