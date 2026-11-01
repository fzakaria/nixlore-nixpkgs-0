From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logmein-hamachi: fix segfault by increasing patchelf's page-size
Date: Sun, 01 Nov 2026 12:30:22 +0000
Message-ID: <581731.patch.f53837397369@nixpkgs.nixlore.dev>
In-Reply-To: <581731@nixpkgs.nixlore.dev>
References: <581731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581731/commits/f5383739736939220855c3d93c226c0c4bccaabc
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logmein-hamachi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/logmein-hamachi/package.nix b/pkgs/by-name/lo/logmein-hamachi/package.nix
index 3207267c3b3d..bdbfc6556fc0 100644
--- a/pkgs/by-name/lo/logmein-hamachi/package.nix
+++ b/pkgs/by-name/lo/logmein-hamachi/package.nix
@@ -33,7 +33,10 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
+    # The binary's segments are 2 MiB aligned, with patchelf's default page size
+    # the grown .dynamic overlaps the text segment and ld.so segfaults on it.
     patchelf \
+      --page-size 2097152 \
       --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
       --set-rpath ${libraries} \
       hamachid
