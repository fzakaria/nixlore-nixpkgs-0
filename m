From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] freenet-core: use deterministic build timestamp
Date: Sun, 26 Jul 2026 01:14:22 +0000
Message-ID: <545814.patch.0ab84774bc6b@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/0ab84774bc6bfd08d4ac8f3d992e4bd230b14526
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/fr/freenet-core/package.nix      |  3 +++
 .../freenet-core/use-source-date-epoch.patch  | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/fr/freenet-core/use-source-date-epoch.patch

diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
index 5828091be839..aa8182410822 100644
--- a/pkgs/by-name/fr/freenet-core/package.nix
+++ b/pkgs/by-name/fr/freenet-core/package.nix
@@ -24,6 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-n+Tj1zrCzAZ/7k+ZK9Wbw1L9xXZhkrOtGudZFvcDdPo=";
 
+  # No upstream fix exists yet; avoid embedding the build machine's wall-clock time.
+  patches = [ ./use-source-date-epoch.patch ];
+
   cargoBuildFlags = [ "--package=freenet" ];
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/fr/freenet-core/use-source-date-epoch.patch b/pkgs/by-name/fr/freenet-core/use-source-date-epoch.patch
new file mode 100644
index 000000000000..c5542a9eba32
--- /dev/null
+++ b/pkgs/by-name/fr/freenet-core/use-source-date-epoch.patch
@@ -0,0 +1,21 @@
+diff --git a/crates/core/build.rs b/crates/core/build.rs
+index 59b5a42..3215e03 100644
+--- a/crates/core/build.rs
++++ b/crates/core/build.rs
+@@ -132,3 +132,15 @@ fn emit_build_metadata() {
+     // Build timestamp (ISO 8601)
+-    let timestamp = chrono::Utc::now().format("%Y-%m-%dT%H:%M:%SZ").to_string();
++    let timestamp = match std::env::var("SOURCE_DATE_EPOCH") {
++        Ok(value) => {
++            let seconds = value
++                .parse::<i64>()
++                .expect("SOURCE_DATE_EPOCH must be a Unix timestamp");
++            chrono::DateTime::<chrono::Utc>::from_timestamp(seconds, 0)
++                .expect("SOURCE_DATE_EPOCH is outside the supported range")
++        }
++        Err(_) => chrono::Utc::now(),
++    }
++    .format("%Y-%m-%dT%H:%M:%SZ")
++    .to_string();
++    println!("cargo:rerun-if-env-changed=SOURCE_DATE_EPOCH");
+     println!("cargo:rustc-env=BUILD_TIMESTAMP={timestamp}");
