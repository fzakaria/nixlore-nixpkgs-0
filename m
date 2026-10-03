From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNavidromeGoPlugin: fix: pass args properly
Date: Sat, 03 Oct 2026 21:03:01 +0000
Message-ID: <569965.patch.be2714e012d7@nixpkgs.nixlore.dev>
In-Reply-To: <569965@nixpkgs.nixlore.dev>
References: <569965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569965/commits/be2714e012d7ea0b6e39b1a7dc121cff358e5542
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
index 641c54d23bdc..9b9454c22d2f 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
@@ -22,17 +22,20 @@ lib.extendMkDerivation {
       src,
       vendorHash,
       meta,
+      nativeBuildInputs ? [ ],
+      ldflags ? [ ],
       passthru ? { },
       ...
     }@args:
-    {
+    args
+    // {
       __structuredAttrs = true;
 
-      nativeBuildInputs = [
+      nativeBuildInputs = nativeBuildInputs ++ [
         navidromePluginInstallHook
       ];
 
-      ldflags = [ "-buildmode=c-shared" ];
+      ldflags = ldflags ++ [ "-buildmode=c-shared" ];
 
       overrideModAttrs = {
         nativeBuildInputs = [
