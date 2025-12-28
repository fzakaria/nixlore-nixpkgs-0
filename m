From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: 1.2.1 -> 1.3.0
Date: Sun, 28 Dec 2025 03:10:42 +0000
Message-ID: <474709.patch.d042ff4f1856@nixpkgs.nixlore.dev>
In-Reply-To: <474709@nixpkgs.nixlore.dev>
References: <474709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474709/commits/d042ff4f1856c0201dd3d97e1fd02dd53ce0bb1c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 7313555ba269..e97b34dd54fb 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -16,16 +16,16 @@
 
 buildGoModule (final: {
   pname = "age";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     tag = "v${final.version}";
-    hash = "sha256-9ZJdrmqBj43zSvStt0r25wjSfnvitdx3GYtM3urHcaA=";
+    hash = "sha256-ToKLdLVi4tqWa3iXLLTYbjyYJv/QUun5ysEeVuiEni4=";
   };
 
-  vendorHash = "sha256-ilRLEV7qOBZbqzg2XQi4kt0JAb/1ftT4JmahYT0zSRU=";
+  vendorHash = "sha256-iVDkYXXR2pXlUVywPgVRNMORxOOEhAmzpSM0xqSQMSQ=";
 
   ldflags = [
     "-s"
@@ -41,7 +41,8 @@ buildGoModule (final: {
     installManPage doc/*.1
   '';
 
-  doInstallCheck = true;
+  # https://github.com/FiloSottile/age/issues/671
+  #doInstallCheck = true;
   installCheckPhase = ''
     if [[ "$("$out/bin/${final.pname}" --version)" == "${final.version}" ]]; then
       echo '${final.pname} smoke check passed'
