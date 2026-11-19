From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack-c: apply patch for CVE-2026-130065
Date: Thu, 19 Nov 2026 00:00:24 +0000
Message-ID: <590166.patch.76157f8d405e@nixpkgs.nixlore.dev>
In-Reply-To: <590166@nixpkgs.nixlore.dev>
References: <590166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590166/commits/76157f8d405e0f945221a6de0e2ee9609e888be1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msgpack-c/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ms/msgpack-c/package.nix b/pkgs/by-name/ms/msgpack-c/package.nix
index eaa1edebdee1..4d375f60529e 100644
--- a/pkgs/by-name/ms/msgpack-c/package.nix
+++ b/pkgs/by-name/ms/msgpack-c/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   gtest,
   zlib,
@@ -18,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7wAYsrB23MIUL+tg3OrSSbNWX01500z1ck8zpiQjS8U=";
   };
 
+  patches = [
+    # check destination capacity in msgpack_vrefbuffer_migrate
+    # fixes CVE-2026-130065
+    (fetchpatch {
+      url = "https://github.com/msgpack/msgpack-c/commit/1c47ce020a019a3d4246e6394176779ecdf9d502.patch";
+      hash = "sha256-ZtsCzg/E/qQJ8RqbCKLljCvqYveKhAqQED53kJTREjk=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
