From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subfinder: 2.8.0 -> 2.9.0
Date: Sat, 04 Oct 2025 08:10:05 +0000
Message-ID: <448465.patch.530c8ed64b2b@nixpkgs.nixlore.dev>
In-Reply-To: <448465@nixpkgs.nixlore.dev>
References: <448465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448465/commits/530c8ed64b2b1ad46a0792acb902215d4741766d
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subfinder/disable-update-check.patch | 4 ++--
 pkgs/by-name/su/subfinder/package.nix                | 8 +++-----
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/su/subfinder/disable-update-check.patch b/pkgs/by-name/su/subfinder/disable-update-check.patch
index 18b16babea23..eeb718bcd725 100644
--- a/pkgs/by-name/su/subfinder/disable-update-check.patch
+++ b/pkgs/by-name/su/subfinder/disable-update-check.patch
@@ -1,5 +1,5 @@
---- a/v2/pkg/runner/options.go
-+++ b/v2/pkg/runner/options.go
+--- a/pkg/runner/options.go
++++ b/pkg/runner/options.go
 @@ -107,7 +107,7 @@ func ParseOptions() *Options {
  
  	flagSet.CreateGroup("update", "Update",
diff --git a/pkgs/by-name/su/subfinder/package.nix b/pkgs/by-name/su/subfinder/package.nix
index 09c8700d15ff..1d5e82653358 100644
--- a/pkgs/by-name/su/subfinder/package.nix
+++ b/pkgs/by-name/su/subfinder/package.nix
@@ -6,18 +6,16 @@
 
 buildGoModule rec {
   pname = "subfinder";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "subfinder";
     tag = "v${version}";
-    hash = "sha256-HfQz0tLBKt16IrtxOT3lX28FcVG05X1hICw5Xq/dQJw=";
+    hash = "sha256-llyzTGy7nj5RFwt0KDPP9Ua1FkcrErW8GdvbSWg3mpk=";
   };
 
-  vendorHash = "sha256-3bHIrjA5Bbl6prF+ttEs+N2Sa4AMZDtRk3ysoIitsdY=";
-
-  modRoot = "./v2";
+  vendorHash = "sha256-z+CKoRxxskyKYmBfIEQjtf8nXuGfWH+4IG98+1eCCmk=";
 
   patches = [
     # Disable automatic version check
