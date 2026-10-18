From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: 2.5.1 -> 2.7.0
Date: Sun, 18 Oct 2026 15:13:46 +0000
Message-ID: <574470.c6251535602@nixpkgs.nixlore.dev>
In-Reply-To: <574470@nixpkgs.nixlore.dev>
References: <574470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574470#issuecomment-6251535602
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to merge, we have the confirmation the bot works as expected and ends up with the same content. No need to add more PR and waste CI compute. The bot will take care of the next ones.


For reference, the logs:
```
Running nixpkgs-update (https://nix-community.org/update-bot/) with UPDATE_INFO: osv-scanner 2.5.1 -> 2.7.0 https://github.com/google/osv-scanner/releases
attrpath: osv-scanner
Checking auto update branch...
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoHash found
[golangModuleVersion] 
[golangModuleVersion] skipping because derivation has updateScript
[npmDepsVersion] 
[npmDepsVersion] No npmDepsHash
[updateScript] 
[updateScript] Success
[updateScript] this derivation will be built:
  /nix/store/yjzj8vsyxj7sa6yb5hr1y2f1pf61jnnv-packages.json.drv
building '/nix/store/yjzj8vsyxj7sa6yb5hr1y2f1pf61jnnv-packages.json.drv'...
structuredAttrs is enabled

Going to be running update for following packages:
 - osv-scanner-2.5.1

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - osv-scanner-2.5.1: UPDATING ...
 - osv-scanner-2.5.1: DONE.

Packages updated!

Diff after rewrites:
diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 1fe021f7a24a..530b07002c9b 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "osv-scanner";
-  version = "2.5.1";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "osv-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBAGlTz+GED9e4O/tCLuica0YgkGp+AgYKIcMHKJ31s=";
+    hash = "sha256-QiViquOBkOl+UnsYZQK8dtE0I2kiOUXT8mfy6/4cFbc=";
   };
 
-  vendorHash = "sha256-5on5A933JvMfUJZjrMImNvNqGK6u9MsNxl425nv0ktU=";
+  vendorHash = "sha256-0IV+50vJv81yUkDHeVOFLjma1Wzg0T7wdbA1ZSKXWgg=";
 
   subPackages = [
     "cmd/osv-scanner"

No auto update branch exists
There might already be an open PR for this update:
- osv-scanner: 2.5.1 -> 2.7.0
  URL "https://api.github.com/repos/NixOS/nixpkgs/issues/574470"


```
