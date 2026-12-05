From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-${version}-modules: postBuild doesn't handle monolithic kernels correctly
Date: Sat, 05 Dec 2026 18:11:56 +0000
Message-ID: <598031.c7442915535@nixpkgs.nixlore.dev>
In-Reply-To: <598031@nixpkgs.nixlore.dev>
References: <598031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598031#issuecomment-7442915535
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested fix.  I am not going to make a PR for this because I can't adequately test it since I _only_ use monolithic kernels.

```diff
--- o/pkgs/os-specific/linux/kmod/aggregator.nix	2026-12-05 13:09:38.416691232 -0500
+++ n/pkgs/os-sepecifc/linux/kmod/aggregator.nix	2026-12-05 13:09:59.283321941 -0500
@@ -19,13 +19,16 @@
   postBuild = ''
     source ${stdenvNoCC}/setup
 
-    if ! test -d "$out/lib/modules"; then
+    if ! test -d "$out/lib/modules" || \
+       [ -n "$(find "$out/lib/modules" \
+                    -maxdepth 0 -type d -empty 2> /dev/null)" ]
+    then
       echo "No modules found."
       # To support a kernel without modules
       exit 0
     fi
 
-    kernelVersion=$(cd $out/lib/modules && ls -d *)
+    kernelVersion=$(cd $out/lib/modules && echo *)
     if test "$(echo $kernelVersion | wc -w)" != 1; then
        echo "inconsistent kernel versions: $kernelVersion"
        exit 1
```
