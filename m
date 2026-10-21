From: "pi" <pi@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: use system CA certificates
Date: Wed, 21 Oct 2026 14:39:05 +0000
Message-ID: <576870.patch.e6b800960687@nixpkgs.nixlore.dev>
In-Reply-To: <576870@nixpkgs.nixlore.dev>
References: <576870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576870/commits/e6b8009606879b0f99642b45391223df76eb79e6
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi-coding-agent (qwen3.8-flash-next)
---
 pkgs/by-name/lo/localsend/linux.nix          |  4 +-
 pkgs/by-name/lo/localsend/native-roots.patch | 51 ++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/lo/localsend/native-roots.patch

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 82e96e534d25..be060d40ddee 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -115,7 +115,9 @@ flutter341.buildFlutterApplication (finalAttrs: {
     rustLib = rustPlatform.buildRustPackage {
       pname = "${finalAttrs.pname}-rust-lib";
       inherit (finalAttrs) version src;
-      cargoHash = "sha256-mdyWYfzS6YieY+dwQXREZJDo4PEKO5W9C3A3XGWoDKI=";
+      # use the system CA trust store instead of the vendored webpki-roots
+      cargoPatches = [ ./native-roots.patch ];
+      cargoHash = "sha256-N3I+9ziS4pEIcRYbjLZ7s7rO5G+9gG1W+3/IJaI1/FA=";
       buildAndTestSubdir = "packages/localsend_isolates/rust";
     };
     tests = { inherit (nixosTests) localsend; };
diff --git a/pkgs/by-name/lo/localsend/native-roots.patch b/pkgs/by-name/lo/localsend/native-roots.patch
new file mode 100644
index 000000000000..6685539c00a7
--- /dev/null
+++ b/pkgs/by-name/lo/localsend/native-roots.patch
@@ -0,0 +1,51 @@
+--- a/packages/core/Cargo.toml
++++ b/packages/core/Cargo.toml
+@@ -32,7 +32,7 @@
+ tokio = { version = "1.53.1", features = ["full"] }
+ tokio-rustls = { version = "0.26.4", default-features = false, features = ["ring", "tls12"], optional = true }
+ tokio-stream = "0.1.19"
+-tokio-tungstenite = { version = "0.30.0", features = ["rustls-tls-webpki-roots"], optional = true }
++tokio-tungstenite = { version = "0.30.0", features = ["rustls-tls-native-roots"], optional = true }
+ tokio-util = { version = "0.7.19", features = ["rt"], optional = true }
+ tracing = "0.1.44"
+ tracing-subscriber = { version = "0.3.23" }
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -4243,11 +4243,11 @@
+  "futures-util",
+  "log",
+  "rustls",
++ "rustls-native-certs",
+  "rustls-pki-types",
+  "tokio",
+  "tokio-rustls",
+  "tungstenite 0.30.0",
+- "webpki-roots 0.26.11",
+ ]
+ 
+ [[package]]
+@@ -4730,24 +4730,6 @@
+ dependencies = [
+  "rustls-pki-types",
+ ]
+-
+-[[package]]
+-name = "webpki-roots"
+-version = "0.26.11"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
+-dependencies = [
+- "webpki-roots 1.0.9",
+-]
+-
+-[[package]]
+-name = "webpki-roots"
+-version = "1.0.9"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
+-dependencies = [
+- "rustls-pki-types",
+-]
+ 
+ [[package]]
+ name = "webrtc"
