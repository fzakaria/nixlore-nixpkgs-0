From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: make $ZIG_GLOBAL_CACHE_DIR fixed
Date: Mon, 19 Oct 2026 23:13:31 +0000
Message-ID: <576160.patch.ef235856e72a@nixpkgs.nixlore.dev>
In-Reply-To: <576160@nixpkgs.nixlore.dev>
References: <576160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576160/commits/ef235856e72a095bdd155a2863276b24aae228c4
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By fixing the value of `$ZIG_GLOBAL_CACHE_DIR` to a constant value,
zig builds that embed paths referencing the cache directory are now
fixed, which helps with reproducibility.
---
 pkgs/development/compilers/zig/setup-hook.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
index 9be840e45308..b8dda04c18ac 100644
--- a/pkgs/development/compilers/zig/setup-hook.sh
+++ b/pkgs/development/compilers/zig/setup-hook.sh
@@ -7,7 +7,8 @@ readonly zigDefaultOptimizeFlag=@zig_default_optimize_flag@
 function zigConfigurePhase {
   runHook preConfigure
 
-  ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+  ZIG_GLOBAL_CACHE_DIR="$NIX_BUILD_TOP/.zig-global-cache"
+  mkdir -p "$ZIG_GLOBAL_CACHE_DIR"
   export ZIG_GLOBAL_CACHE_DIR
 
   runHook postConfigure
