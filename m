From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pesde: unvendor libgit2
Date: Sat, 24 Oct 2026 09:39:16 +0000
Message-ID: <578231.patch.cc0e7e56d6b5@nixpkgs.nixlore.dev>
In-Reply-To: <578231@nixpkgs.nixlore.dev>
References: <578231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578231/commits/cc0e7e56d6b5402b0bb7168ae44844806427b47b
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pesde/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
index 406be6767935..df77b27061a4 100644
--- a/pkgs/by-name/pe/pesde/package.nix
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   dbus,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage {
@@ -21,10 +22,13 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-/jQmlkgWY6tqenwi/ceavGkz8BPwvx+DCzBjKA0w5ZU=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
     dbus
+    libgit2
   ];
   buildFeatures = [ "bin" ];
 
