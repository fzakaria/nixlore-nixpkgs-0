From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] klee: disable assertions
Date: Fri, 22 Aug 2025 16:54:54 +0000
Message-ID: <435927.patch.97ebc87ea058@nixpkgs.nixlore.dev>
In-Reply-To: <435927@nixpkgs.nixlore.dev>
References: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927/commits/97ebc87ea0584ec2fc8dac8b1faf4f54d715a594
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our LLVM is no longer built with these, so the build system actually
warns about the current default (and it breaks use with LLVM ≥ 18).
---
 pkgs/applications/science/logic/klee/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index c44cf44f5209..c85e961d6bf3 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -21,7 +21,7 @@
   includeDebugInfo ? true,
 
   # Enable KLEE asserts. Defaults to true, since LLVM is built with them.
-  asserts ? true,
+  asserts ? false,
 
   # Build the KLEE runtime in debug mode. Defaults to true, as this improves
   # stack traces of the software under test.
