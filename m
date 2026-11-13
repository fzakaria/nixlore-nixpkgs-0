From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aggregateModules: fix incorrect logic in determining presence of kmods
Date: Fri, 13 Nov 2026 08:53:58 +0000
Message-ID: <587564.patch.c5f635f64877@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564/commits/c5f635f6487720865039d227b260b6c140be1e94
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4c2edecc43ff ("aggregateModules: Restrict pathsToLink"), `buildEnv`
creates `$out/lib/modules` unconditionally, therefore it will always
exist but contents depend on the value of `CONFIG_MODULES`.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index c32e4177e581..cebe1845dd0a 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -19,7 +19,7 @@ buildEnv {
   postBuild = ''
     source ${stdenvNoCC}/setup
 
-    if ! test -d "$out/lib/modules"; then
+    if [ -z "$(ls -A "$out/lib/modules")" ]; then
       echo "No modules found."
       # To support a kernel without modules
       exit 0
