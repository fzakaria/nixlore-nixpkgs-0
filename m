From: "Tim Waterhouse" <tim@timwaterhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: use env.NIX_CFLAGS_COMPILE instead of NIX_CFLAGS_COMPILE directly
Date: Wed, 03 Sep 2025 17:03:43 +0000
Message-ID: <439910.patch.1d5703a302e5@nixpkgs.nixlore.dev>
In-Reply-To: <439910@nixpkgs.nixlore.dev>
References: <439910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439910/commits/1d5703a302e55fc2d762444fbe1c0cf9900d278b
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By not using env the current code causes problems for anyone globally
overriding compile flags. This fix repairs the expected behavior.

Break appears in https://github.com/NixOS/nixpkgs/pull/437584.
---
 pkgs/tools/package-management/nix/dependencies.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 82f844f82887..b7d0ad63ff97 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -19,7 +19,7 @@ regular@{
           # small, run Nix with GC_PRINT_STATS=1 and look for messages
           # such as `Mark stack overflow`, `No room to copy back mark
           # stack`, and `Grew mark stack to ... frames`.
-          NIX_CFLAGS_COMPILE = "-DINITIAL_MARK_STACK_SIZE=1048576";
+          env.NIX_CFLAGS_COMPILE = "-DINITIAL_MARK_STACK_SIZE=1048576";
         });
 
     aws-sdk-cpp =
