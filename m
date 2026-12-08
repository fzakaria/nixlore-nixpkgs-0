From: "tbodt" <tbodt@tbodt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix building with no modules
Date: Tue, 08 Dec 2026 06:50:18 +0000
Message-ID: <599087.patch.577542cc9f32@nixpkgs.nixlore.dev>
In-Reply-To: <599087@nixpkgs.nixlore.dev>
References: <599087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599087/commits/577542cc9f323517e9972bf0790b0f8a157d1ab7
X-GitHub-Login: tbodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv produces empty directories for the entries in pathsToLink for
which nothing is installed. test -d passes on an empty directory. So
instead use echo with glob to check the directory contents.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index c32e4177e581..b332fbeefc2e 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -19,7 +19,7 @@ buildEnv {
   postBuild = ''
     source ${stdenvNoCC}/setup
 
-    if ! test -d "$out/lib/modules"; then
+    if test -z "$(echo $out/lib/modules/*)"; then
       echo "No modules found."
       # To support a kernel without modules
       exit 0
