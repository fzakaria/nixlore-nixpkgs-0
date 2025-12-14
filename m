From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: 0.24.1 -> 0.24.2
Date: Sun, 14 Dec 2025 06:21:53 +0000
Message-ID: <470635.patch.24c8501580e0@nixpkgs.nixlore.dev>
In-Reply-To: <470635@nixpkgs.nixlore.dev>
References: <470635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470635/commits/24c8501580e0e0c9dd36be8d870833d510ddc1d4
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bpftrace/bpftrace/compare/v0.24.1...v0.24.2
Changelog: https://github.com/bpftrace/bpftrace/releases/tag/v0.24.2

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/bp/bpftrace/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 8ca62fb0ea9f..274a489c2c52 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -23,24 +23,15 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftrace";
-  version = "0.24.1";
+  version = "0.24.2";
 
   src = fetchFromGitHub {
     owner = "bpftrace";
     repo = "bpftrace";
     rev = "v${version}";
-    hash = "sha256-Wt1MXKOg48477HMszq1GAjs+ZELbfAfp+P2AYa+dg+Q=";
+    hash = "sha256-LkiHwmKU+TOtn6mDvlqIKvSOQaU320aVQOkcElzB7gM=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "attach_tracepoint_with_enums.patch";
-      url = "https://github.com/bpftrace/bpftrace/pull/4714.patch";
-      includes = [ "src/ast/passes/clang_parser.cpp" ];
-      hash = "sha256-xk+/eBNJJJSUqNTs0HFr0BAaqRB5B7CNWRSmnoBMTs0=";
-    })
-  ];
-
   buildInputs = with llvmPackages; [
     llvm
     libclang
