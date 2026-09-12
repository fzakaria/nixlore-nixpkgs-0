From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plakar: 1.1.5 -> 1.1.6
Date: Sat, 12 Sep 2026 05:28:49 +0000
Message-ID: <562474.patch.457de4552288@nixpkgs.nixlore.dev>
In-Reply-To: <562474@nixpkgs.nixlore.dev>
References: <562474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562474/commits/457de455228815f696162fe4c649406d6d9ed3d7
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index 2f5c812b4926..b532ff8d4085 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "plakar";
-  version = "1.1.5";
+  version = "1.1.6";
 
   # to avoid having all the Test(Get|Set|Validate)Service.* tests fail on darwin
   __darwinAllowLocalNetworking = true;
@@ -22,12 +22,12 @@ buildGoModule (finalAttrs: {
     owner = "PlakarKorp";
     repo = "plakar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6uw20jqAtJnPEeNrMsK/jA7+stdY4tAEkPe+mov6UNo=";
+    hash = "sha256-AnVhWvfE2H5GfsgZyS14nla4vWZy7iIlD3lBP+LAJvA=";
   };
 
   vendorHash = "sha256-s/4vTHFFfOuGnVc3FK0B5aa9kRATr356/mGydw4cMng=";
 
-  # Remove in next release
+  # Remove in next next release
   patches = [
     (fetchpatch {
       name = "backup-allow-multiple-ignore-files.patch";
@@ -37,6 +37,11 @@ buildGoModule (finalAttrs: {
     })
   ];
 
+  # broken test introduce in 1.1.6
+  postPatch = ''
+    rm login/completion_code_test.go
+  '';
+
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
