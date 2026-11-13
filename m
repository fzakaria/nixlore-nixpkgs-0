From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kernel/modules-closure: fix incorrect logic in determining presence of kmods
Date: Fri, 13 Nov 2026 08:53:59 +0000
Message-ID: <587564.patch.3a003c7ae8ca@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564/commits/3a003c7ae8caeb6c55610172196d1fb99f02fc07
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4c2edecc43ff ("aggregateModules: Restrict pathsToLink"), `buildEnv`
creates `$out/lib/modules` unconditionally, therefore it will always
exist but contents depend on the value of `CONFIG_MODULES`.
---
 pkgs/build-support/kernel/modules-closure.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index f49c5ca49929..a2c40ef0d9c9 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -1,7 +1,7 @@
 # When no modules are built, the $out/lib/modules directory will not
 # exist. Because the rest of the script assumes it does exist, we
 # handle this special case first.
-if ! test -d "$kernel/lib/modules"; then
+if [ -z "$(ls -A "$kernel/lib/modules")" ]; then
     if test -z "$rootModules" || test -n "$allowMissing"; then
         mkdir -p "$out"
         exit 0
