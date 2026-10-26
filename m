From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aggregateModules: Use native kmod
Date: Mon, 26 Oct 2026 20:54:59 +0000
Message-ID: <579390.patch.7ce4c129d565@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390/commits/7ce4c129d565329d975c52b9709e95ce65d5e665
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 162e39d27ecc..e28613c9cd01 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -15,6 +15,11 @@ buildEnv {
     "/etc/depmod.d"
   ];
 
+  derivationArgs = {
+    strictDeps = true;
+    nativeBuildInputs = [ kmod ];
+  };
+
   postBuild = ''
     if ! test -d "$out/lib/modules"; then
       echo "No modules found."
@@ -36,7 +41,7 @@ buildEnv {
     # kernel version number, otherwise depmod will use `uname -r'.
     if test -w $out/lib/modules/$kernelVersion; then
         rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*|cer)
-        ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
+        depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
         cd -- "$out/lib/modules/$kernelVersion"
 
         # Merge the single‐module certificates for external modules.
