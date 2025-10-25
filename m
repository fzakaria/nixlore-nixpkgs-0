From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: fix CVE-2025-62518
Date: Sat, 25 Oct 2025 08:43:37 +0000
Message-ID: <455479.patch.ff5258847e9e@nixpkgs.nixlore.dev>
In-Reply-To: <455479@nixpkgs.nixlore.dev>
References: <455479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455479/commits/ff5258847e9e176a7b19b34972b9d915a3a968e7
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zed-editor/0003-cve-2025-62518.patch   | 29 +++++++++++++++++++
 pkgs/by-name/ze/zed-editor/package.nix        |  6 +++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ze/zed-editor/0003-cve-2025-62518.patch

diff --git a/pkgs/by-name/ze/zed-editor/0003-cve-2025-62518.patch b/pkgs/by-name/ze/zed-editor/0003-cve-2025-62518.patch
new file mode 100644
index 000000000000..d02b37e8856d
--- /dev/null
+++ b/pkgs/by-name/ze/zed-editor/0003-cve-2025-62518.patch
@@ -0,0 +1,29 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index bb1e8d9516..92fd68cbbc 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1021,9 +1021,9 @@ dependencies = [
+
+ [[package]]
+ name = "async-tar"
+-version = "0.5.0"
++version = "0.5.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a42f905d4f623faf634bbd1e001e84e0efc24694afa64be9ad239bf6ca49e1f8"
++checksum = "d1937db2d56578aa3919b9bdb0e5100693fd7d1c0f145c53eb81fbb03e217550"
+ dependencies = [
+  "async-std",
+  "filetime",
+diff --git a/Cargo.toml b/Cargo.toml
+index 9152dfd23c..5687b08b65 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -398,7 +398,7 @@ async-dispatcher = "0.1"
+ async-fs = "2.1"
+ async-pipe = { git = "https://github.com/zed-industries/async-pipe-rs", rev = "82d00a04211cf4e1236029aa03e6b6ce2a74c553" }
+ async-recursion = "1.0.0"
+-async-tar = "0.5.0"
++async-tar = "0.5.1"
+ async-trait = "0.1"
+ async-tungstenite = "0.29.1"
+ async-watch = "0.3.1
\ No newline at end of file
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6e0412eb3453..239d323376e7 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -124,6 +124,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoPatches = [
     ./0002-fix-duplicate-reqwest.patch
+    # Upstream commit doesn't apply cleanly to 0.189.5 and we can't upgrade to newer
+    # releases on 25.05 as they require a newer version of the Rust compiler.
+    # https://github.com/zed-industries/zed/commit/4a93719b6b5666fd04cbe63fd90aba28c3547f0d
+    ./0003-cve-2025-62518.patch
   ];
 
   postPatch =
@@ -138,7 +142,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail "inner.redirect(policy)" "inner.redirect_policy(policy)"
     '';
 
-  cargoHash = "sha256-YhdwCNTbBphWugguoWQqrGf2fRB5Jv40MElW6hbcxtk=";
+  cargoHash = "sha256-86Y2fyeiCYPWdg2ygt7RbUFrHVIc53yDeqvT7Unmndo=";
 
   nativeBuildInputs = [
     cmake
