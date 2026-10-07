From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] aggregateModules: merge certificates from external modules
Date: Wed, 07 Oct 2026 05:17:21 +0000
Message-ID: <571181.patch.6bd752674493@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/6bd7526744938b14c4dfa09ec1d0378d867966f2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 153eda3a7eef..ad7d3b330b7d 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -33,8 +33,15 @@ buildEnv {
     # Regenerate the depmod map files.  Be sure to pass an explicit
     # kernel version number, otherwise depmod will use `uname -r'.
     if test -w $out/lib/modules/$kernelVersion; then
-        rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*)
+        rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*|cer)
         ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
+        cd -- "$out/lib/modules/$kernelVersion"
+
+        # Merge the single‐module certificates for external modules.
+        cp --no-preserve=mode,ownership --remove-destination \
+          -- "$(readlink -f modules.cer)" modules.cer
+        sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
+            | xargs -d'\n' cat >> modules.cer
     fi
   '';
 }
