From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shim-unsigned: fix build with binutils 2.46
Date: Fri, 22 May 2026 14:10:11 +0000
Message-ID: <523050.patch.0ffae4a1decc@nixpkgs.nixlore.dev>
In-Reply-To: <523050@nixpkgs.nixlore.dev>
References: <523050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523050/commits/0ffae4a1deccd6c9ae8e6aa67620add29f751778
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shim-unsigned/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sh/shim-unsigned/package.nix b/pkgs/by-name/sh/shim-unsigned/package.nix
index 96ded033bea1..62f0ce0e4124 100644
--- a/pkgs/by-name/sh/shim-unsigned/package.nix
+++ b/pkgs/by-name/sh/shim-unsigned/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   elfutils,
   vendorCertFile ? null,
@@ -31,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix build with binutils 2.46.
+    (fetchpatch2 {
+      url = "https://github.com/rhboot/shim/commit/c4665d282072df2ed8ab6ae1d5fa0de41e5db02f.patch?full_index=1";
+      hash = "sha256-0QGqEo5qu3TrG9yqwQLZGuKhgoeReF+RrJzlOVQYDmA=";
+    })
+  ];
+
   buildInputs = [ elfutils ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-I${toString elfutils.dev}/include" ];
