From: "Kevin Mehall" <km@kevinmehall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk: Fix build with GCC 16 by patching libdeflate version
Date: Sat, 03 Oct 2026 21:00:26 +0000
Message-ID: <569964.patch.2f8e847d935e@nixpkgs.nixlore.dev>
In-Reply-To: <569964@nixpkgs.nixlore.dev>
References: <569964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569964/commits/2f8e847d935ebfddb6fbe9b3814061ffca969705
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk/package.nix             |  6 ++++-
 .../tr/trunk/update-libdeflate-gcc-16.patch   | 27 +++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/tr/trunk/update-libdeflate-gcc-16.patch

diff --git a/pkgs/by-name/tr/trunk/package.nix b/pkgs/by-name/tr/trunk/package.nix
index a0318ef1f310..658d70b4642a 100644
--- a/pkgs/by-name/tr/trunk/package.nix
+++ b/pkgs/by-name/tr/trunk/package.nix
@@ -17,12 +17,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-0T8ZkBA1Zf4z2HXYeBwJ+2EGoUpxGrqSb4fS4CnL28A=";
   };
 
+  cargoPatches = [
+    ./update-libdeflate-gcc-16.patch # https://github.com/NixOS/nixpkgs/issues/569854
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
   # requires network
   checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
 
-  cargoHash = "sha256-/5zvbSlMzZHxnAwuu0Jd6WVVjxJtIAQpRwZZHgYyPbs=";
+  cargoHash = "sha256-8HwfZ9dyplxc405rM33uNnjNt5JBFGWcmDNZJGMha9s=";
 
   meta = {
     homepage = "https://github.com/trunk-rs/trunk";
diff --git a/pkgs/by-name/tr/trunk/update-libdeflate-gcc-16.patch b/pkgs/by-name/tr/trunk/update-libdeflate-gcc-16.patch
new file mode 100644
index 000000000000..9157a59a1654
--- /dev/null
+++ b/pkgs/by-name/tr/trunk/update-libdeflate-gcc-16.patch
@@ -0,0 +1,27 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index a0a353e..048f992 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1960,18 +1960,18 @@ checksum = "c19937216e9d3aa9956d9bb8dfc0b0c8beb6058fc4f7a4dc4d850edf86a237d6"
+ 
+ [[package]]
+ name = "libdeflate-sys"
+-version = "1.23.1"
++version = "1.25.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "38b72ad3fbf5ac78f2df7b36075e48adf2459b57c150b9e63937d0204d0f9cd7"
++checksum = "72753e0008ea87963d2f0770042d0df7abe51fafbb8dcaf618ac440f2f1fec0a"
+ dependencies = [
+  "cc",
+ ]
+ 
+ [[package]]
+ name = "libdeflater"
+-version = "1.23.1"
++version = "1.25.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "013344b17f9dceddff4872559ae19378bd8ee0479eccdd266d2dd2e894b4792f"
++checksum = "d1ee41cf6fb1bb6030dfb59ffb7bc01ab26aade44142084c87f0fc7a1658fe71"
+ dependencies = [
+  "libdeflate-sys",
+ ]
