From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] lib.systems.parse: avoid some function calls
Date: Thu, 14 May 2026 19:12:30 +0000
Message-ID: <520174.patch.c344980c195d@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174/commits/c344980c195df0e785b23a1c04d304060f281823
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index d51bb63d05a4..46f75a4aca92 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -898,6 +898,8 @@ rec {
       getVendor = name: vendors.${name} or (throw "Unknown vendor: ${name}");
       getKernel = name: kernels.${name} or (throw "Unknown kernel: ${name}");
       getAbi = name: abis.${name} or (throw "Unknown ABI: ${name}");
+      hasDarwinPrefix = hasPrefix "darwin";
+      hasBsdPrefix = hasPrefix "netbsd";
     in
     {
       cpu,
@@ -925,10 +927,10 @@ rec {
           else
             vendors.unknown;
         kernel =
-          if hasPrefix "darwin" args.kernel then
-            getKernel "darwin"
-          else if hasPrefix "netbsd" args.kernel then
-            getKernel "netbsd"
+          if hasDarwinPrefix args.kernel then
+            kernels.darwin
+          else if hasBsdPrefix args.kernel then
+            kernels.netbsd
           else
             getKernel (removeAbiSuffix args.kernel);
         abi =
