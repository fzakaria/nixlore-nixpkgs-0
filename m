From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazesym-c: fix build on aarch64-linux
Date: Sat, 14 Nov 2026 02:16:23 +0000
Message-ID: <587938.patch.1bd824d4af7c@nixpkgs.nixlore.dev>
In-Reply-To: <587938@nixpkgs.nixlore.dev>
References: <587938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587938/commits/1bd824d4af7c8f99002473991c03ccb810e38513
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blazesym-c/package.nix           |  4 +++-
 .../bl/blazesym-c/update-libbpf-sys.patch        | 16 ++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bl/blazesym-c/update-libbpf-sys.patch

diff --git a/pkgs/by-name/bl/blazesym-c/package.nix b/pkgs/by-name/bl/blazesym-c/package.nix
index c6581790048f..2b23cbb5bdd6 100644
--- a/pkgs/by-name/bl/blazesym-c/package.nix
+++ b/pkgs/by-name/bl/blazesym-c/package.nix
@@ -18,7 +18,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-WwL/IbR7y916yvFZGdyHlrexqoyr2wDTNalaKMCdnRs=";
   };
 
-  cargoHash = "sha256-uMb45eScPjJV3NXcqr6TMJQZI/IHYY9cXgprG2j4UJA=";
+  cargoPatches = [ ./update-libbpf-sys.patch ];
+
+  cargoHash = "sha256-gVGi1n4xnu1L2ONmm3DtIqNRf0czGmfGZgpRORPWTRI=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/bl/blazesym-c/update-libbpf-sys.patch b/pkgs/by-name/bl/blazesym-c/update-libbpf-sys.patch
new file mode 100644
index 000000000000..1b7017f4a275
--- /dev/null
+++ b/pkgs/by-name/bl/blazesym-c/update-libbpf-sys.patch
@@ -0,0 +1,16 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 5dd6de4..91ba09a 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1416,9 +1416,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "libbpf-sys"
+-version = "1.7.0+v1.7.0"
++version = "1.7.1+v1.7.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a109478760b2900aa2a6f2087e9d0de1d9c535b1758602af2845d5d2ccfaed7c"
++checksum = "222dd409cbd4db5e9d40410d17a168e1f80446386ae7bafbefa9bd0c1183ff64"
+ dependencies = [
+  "cc",
+  "nix",
