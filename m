From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deltalake: fix rust build
Date: Sat, 14 Nov 2026 19:46:38 +0000
Message-ID: <588315.patch.1204dedf5766@nixpkgs.nixlore.dev>
In-Reply-To: <588315@nixpkgs.nixlore.dev>
References: <588315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588315/commits/1204dedf57667cf402ae477cdbc5ddd4b0387bd7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltalake/default.nix | 11 ++++++++++-
 pkgs/top-level/python-packages.nix                    |  2 +-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index 091ba6255ccb..adf1bc806fcc 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -9,8 +9,10 @@
   pkg-config,
 
   # buildInputs
-  openssl,
+  aws-lc,
   libiconv,
+  openssl,
+  zstd,
 
   # dependencies
   arro3-core,
@@ -58,6 +60,11 @@ buildPythonPackage (finalAttrs: {
     rm -r python/.cargo
   '';
 
+  # keeps tikv-jemalloc-sys on its vendored static jemalloc
+  postConfigure = ''
+    unset JEMALLOC_OVERRIDE
+  '';
+
   env = {
     OPENSSL_NO_VENDOR = 1;
     # Previously set in python/.cargo/config.toml
@@ -78,7 +85,9 @@ buildPythonPackage (finalAttrs: {
   ]);
 
   buildInputs = [
+    aws-lc
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b25f75f0d03..a40ecf765742 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4356,7 +4356,7 @@ self: super: with self; {
 
   deltachat2 = callPackage ../development/python-modules/deltachat2 { };
 
-  deltalake = callPackage ../development/python-modules/deltalake { };
+  deltalake = callPackage ../development/python-modules/deltalake { inherit (pkgs) zstd; };
 
   deluge-client = callPackage ../development/python-modules/deluge-client { };
 
