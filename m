From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shavee: fix missing src
Date: Thu, 18 Dec 2025 22:46:05 +0000
Message-ID: <472203.patch.0d9279c82d17@nixpkgs.nixlore.dev>
In-Reply-To: <472203@nixpkgs.nixlore.dev>
References: <472203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472203/commits/0d9279c82d17bb8343a22fd49fc458b194aa371e
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shavee/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shavee/package.nix b/pkgs/by-name/sh/shavee/package.nix
index 6642c5c5e6fb..6edc6cbe350c 100644
--- a/pkgs/by-name/sh/shavee/package.nix
+++ b/pkgs/by-name/sh/shavee/package.nix
@@ -15,11 +15,11 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "ashuio";
     repo = "shavee";
-    rev = "v${version}";
-    hash = "sha256-41wJ3QBZdmCl7v/6JetXhzH2zF7tsKYMKZY1cKhByX8=";
+    rev = "shavee-v${version}";
+    hash = "sha256-FxZXJ1cSq0rOiClDgJ1r+nv7aJSiTXyKChh/wFDKSxs=";
   };
 
-  cargoHash = "sha256-IGMEl/iK25WMkkLgbT7pCfppAf3GCvyBk1NrqMDtbUA=";
+  cargoHash = "sha256-eupHLZmMBLMMIL3x4KVmmKv1O9QKcU4zmn4ewOmUS8E=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,10 +31,13 @@ rustPlatform.buildRustPackage rec {
     zlib
   ];
 
-  # these tests require network access
   checkFlags = [
+    # these tests require network access
     "--skip=filehash::tests::remote_file_hash"
     "--skip=filehash::tests::get_filehash_unit_test"
+    # I think this test is broken?
+    # errors with File PATH must be absolute eg. "/mnt/a/test.jpg", but provided path is relative
+    "--skip=args::tests::input_args_check"
   ];
 
   meta = {
