From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch-shebangs: always --update --host shebangs
Date: Sun, 18 Jan 2026 13:41:59 +0000
Message-ID: <481311.patch.ae1e4671b1bd@nixpkgs.nixlore.dev>
In-Reply-To: <481311@nixpkgs.nixlore.dev>
References: <481311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481311/commits/ae1e4671b1bd654623ac18347d5b347cebe94d59
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many sources of packages mix scripts meant for build and host platforms
in the same folder. Two examples of that are `curl` & `lirc`, installing
on the host platform `wcurl` & several other executables respectively.

When `patchShebangs` runs during patch phase, it uses the build
platform. When it runs automatically upon the outputs in the fixup
phase, there's no reason it shouldn't `--update` the shebangs of the
scripts patched in the patch phase.

The common scenario this addresses is upstream source directories
containing shell scripts used for both build and host platforms. In
such cases, patching with `--host --update` during `postFixup` is
necessary (as done for curl and lirc), since the fixup phase should
reconcile any build-platform shebangs applied earlier.

A concern was raised about `foo-config`-style scripts intended for the
build platform that end up in $out without split outputs. Such cases
are considered rare: these scripts are typically generated after the
configure phase (and thus not affected by an earlier `patchShebangs`
call), or can be handled explicitly via `patchShebangs --update --build
$out/bin/foo-config`, or ideally by splitting outputs properly.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..e15be2dc8443 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -162,7 +162,7 @@ patchShebangsAuto () {
         if [[ "$output" != out && "$output" = "$outputDev" ]]; then
             patchShebangs --build "$prefix"
         else
-            patchShebangs --host "$prefix"
+            patchShebangs --update --host "$prefix"
         fi
     fi
 }
