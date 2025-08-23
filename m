From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] libfm: 1.3.2 -> 1.4.0
Date: Sat, 23 Aug 2025 07:38:33 +0000
Message-ID: <436105.patch.2e1742e6dadb@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105/commits/2e1742e6dadb9702dac4684af8667260cb3f1ce0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfm/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libfm/package.nix b/pkgs/by-name/li/libfm/package.nix
index b7ea50a6e8c7..6b2eacdc2b2c 100644
--- a/pkgs/by-name/li/libfm/package.nix
+++ b/pkgs/by-name/li/libfm/package.nix
@@ -23,23 +23,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = if extraOnly then "libfm-extra" else "libfm";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "lxde";
     repo = "libfm";
     tag = finalAttrs.version;
-    hash = "sha256-SQHV4kv8Fz24x7g2G8qc+uJR9qeN1Ez1KHnKK9YULY0=";
+    hash = "sha256-dmu5ygPuZe2YWAzIVPx5zskQeB51hXcLbMczxWgCr78=";
   };
 
-  patches = [
-    # Add casts to fix -Werror=incompatible-pointer-types
-    (fetchpatch {
-      url = "https://github.com/lxde/libfm/commit/fbcd183335729fa3e8dd6a837c13a23ff3271000.patch";
-      hash = "sha256-RbX8jkP/5ao6NWEnv8Pgy4zwZaiDsslGlRRWdoV3enA=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     vala
