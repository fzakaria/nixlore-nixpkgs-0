From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] devenv: use native zstd and aws-lc
Date: Thu, 29 Oct 2026 06:09:00 +0000
Message-ID: <580394.patch.84f55dc24634@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/84f55dc246342a05635611e71f5b7b4fa1d38ecb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index a8aa99767ef7..c9b2dadf7bb3 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -11,6 +11,7 @@
   testers,
   cachix,
   nixVersions,
+  aws-lc,
   openssl,
   dbus,
   protobuf,
@@ -19,6 +20,7 @@
   glibcLocalesUtf8,
   boehmgc,
   libghostty-vt,
+  zstd,
   llvmPackages,
   nixd,
   bash,
@@ -68,7 +70,6 @@ buildRustPackage {
   env = {
     RUSTFLAGS = "--cfg tracing_unstable";
     LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
-    OPENSSL_NO_VENDOR = "1";
     DEVENV_IS_RELEASE = true;
   };
 
@@ -91,6 +92,7 @@ buildRustPackage {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
     dbus
@@ -103,6 +105,7 @@ buildRustPackage {
     nix_components.nix-cmd-c
     nix_components.nix-fetchers-c
     nix_components.nix-main-c
+    zstd
   ];
 
   nativeCheckInputs = [
