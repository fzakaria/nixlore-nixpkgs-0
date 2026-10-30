From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vector: 0.60.0 -> 0.61.0
Date: Fri, 30 Oct 2026 03:35:17 +0000
Message-ID: <580798.patch.48baea79b565@nixpkgs.nixlore.dev>
In-Reply-To: <580798@nixpkgs.nixlore.dev>
References: <580798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580798/commits/48baea79b5656fb164dd8a4e747ef75c1e799389
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol low in omp/18.14.0
---
 pkgs/by-name/ve/vector/package.nix            |  11 +-
 .../sqlx-native-roots-and-bump-webpki.patch   | 111 +-----------------
 2 files changed, 8 insertions(+), 114 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index ea676362dca3..b7a4015463a6 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -28,19 +28,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
-  version = "0.60.0";
+  version = "0.61.0";
 
   src = fetchFromGitHub {
     owner = "vectordotdev";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cV1BXvdMiHvm7igf0qSvECPtPvOzTQNadOGMkpcHYS8=";
+    hash = "sha256-mbfD8mcn3O+dewq7VG9l3es6za0C47pk1xxBRDm2ybs=";
   };
 
   cargoPatches = [
     # Make the postgres and doris sinks (sqlx) use the system CA store
-    # instead of webpki-roots, and bump webpki-roots >= 1.0.10 and
-    # rustls-webpki >= 0.103.16 for the remaining compiled-in copies.
     # https://github.com/NixOS/nixpkgs/issues/576544
     ./sqlx-native-roots-and-bump-webpki.patch
   ];
@@ -51,7 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./mongodb-metrics-system-ca.patch
   ];
 
-  cargoHash = "sha256-aFDO02KB5jqZsDJHrdeLLDDUZxRGEVWwjGo6LUIywiU=";
+  cargoHash = "sha256-FOqW75iqSbYtPmVefUKIlkzzrS4AmR3wxzSMFqfAf8s=";
+
+  # cargo-auditable passes Vector's aws-config feature to vdev, which has no such feature.
+  auditable = false;
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/ve/vector/sqlx-native-roots-and-bump-webpki.patch b/pkgs/by-name/ve/vector/sqlx-native-roots-and-bump-webpki.patch
index 6493a405b39d..b57c30c47b31 100644
--- a/pkgs/by-name/ve/vector/sqlx-native-roots-and-bump-webpki.patch
+++ b/pkgs/by-name/ve/vector/sqlx-native-roots-and-bump-webpki.patch
@@ -2,121 +2,14 @@ diff --git a/Cargo.lock b/Cargo.lock
 index 5a92226..8a55f65 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1075,7 +1075,7 @@ dependencies = [
-  "ring",
-  "rustls-native-certs 0.8.1",
-  "rustls-pki-types",
-- "rustls-webpki 0.103.15",
-+ "rustls-webpki 0.103.16",
-  "serde",
-  "serde_json",
-  "serde_nanos",
-@@ -5875,7 +5875,7 @@ dependencies = [
-  "tokio",
-  "tokio-rustls 0.26.2",
-  "tower-service",
-- "webpki-roots 0.26.1",
-+ "webpki-roots 0.26.11",
- ]
- 
- [[package]]
-@@ -7537,7 +7537,7 @@ dependencies = [
-  "tokio-util",
-  "typed-builder",
-  "uuid",
-- "webpki-roots 1.0.4",
-+ "webpki-roots 1.0.10",
- ]
- 
- [[package]]
-@@ -10281,7 +10281,7 @@ dependencies = [
-  "wasm-bindgen-futures",
-  "wasm-streams 0.4.0",
-  "web-sys",
-- "webpki-roots 1.0.4",
-+ "webpki-roots 1.0.10",
- ]
- 
- [[package]]
-@@ -10630,7 +10630,7 @@ dependencies = [
-  "once_cell",
-  "ring",
-  "rustls-pki-types",
-- "rustls-webpki 0.103.15",
-+ "rustls-webpki 0.103.16",
-  "subtle",
-  "zeroize",
- ]
-@@ -10702,7 +10702,7 @@ dependencies = [
-  "rustls 0.23.46",
-  "rustls-native-certs 0.8.1",
-  "rustls-platform-verifier-android",
-- "rustls-webpki 0.103.15",
-+ "rustls-webpki 0.103.16",
-  "security-framework 3.7.0",
-  "security-framework-sys",
-  "webpki-root-certs",
-@@ -10728,9 +10728,9 @@ dependencies = [
- 
- [[package]]
- name = "rustls-webpki"
--version = "0.103.15"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "ring",
-  "rustls-pki-types",
 @@ -11607,6 +11607,7 @@ dependencies = [
   "once_cell",
   "percent-encoding",
-  "rustls 0.23.46",
-+ "rustls-native-certs 0.8.1",
+  "rustls",
++ "rustls-native-certs",
   "serde",
   "serde_json",
   "sha2 0.10.9",
-@@ -11616,7 +11617,6 @@ dependencies = [
-  "tokio-stream",
-  "tracing 0.1.44",
-  "url",
-- "webpki-roots 0.26.1",
- ]
- 
- [[package]]
-@@ -12498,7 +12498,7 @@ dependencies = [
-  "tokio",
-  "tokio-rustls 0.26.2",
-  "tokio-util",
-- "webpki-roots 0.26.1",
-+ "webpki-roots 0.26.11",
- ]
- 
- [[package]]
-@@ -14516,18 +14516,18 @@ dependencies = [
- 
- [[package]]
- name = "webpki-roots"
--version = "0.26.1"
-+version = "0.26.11"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b3de34ae270483955a94f4b21bdaaeb83d508bb84a01435f393818edb0012009"
-+checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
- dependencies = [
-- "rustls-pki-types",
-+ "webpki-roots 1.0.10",
- ]
- 
- [[package]]
- name = "webpki-roots"
--version = "1.0.4"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b2878ef029c47c6e8cf779119f20fcf52bde7ad42a731b2a304bc221df17571e"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
 diff --git a/Cargo.toml b/Cargo.toml
 index 3e72bd2..27bb477 100644
 --- a/Cargo.toml
