From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Fri, 14 Aug 2026 05:31:59 +0000
Message-ID: <537416.c5289862751@nixpkgs.nixlore.dev>
In-Reply-To: <537416@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#issuecomment-5289862751
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested.

```bash
@zehuajun ➜ /workspaces/nixpkgs (441c65f443dc) $ git --no-pager diff
diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f857827a96f1..46cf21c42048 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.58";
+  version = "1.0.87";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqaxcmzX/79vM2EI8wD4ZAFsUfqWvPAovlpmuDP1IWU=";
+    hash = "sha256-Rxr0XazNqNzxACLuxVEY+wvlxENZGP4GkmBuEAqu7CA=";
   };
 
-  vendorHash = "sha256-M0/Y62Y+M/P1B/YIDjX5bEyB/GKihCWQakTWVd7zvBg=";
+  vendorHash = "sha256-WClES7ilNmQ0018Qf13tNHouE/SIwh99MaewZ7VGQ2E=";
 
   subPackages = [ "." ];
```

The metaData hash was not updated because it did not change, but it can be updated normally.

```bash
@zehuajun ➜ /workspaces/nixpkgs (441c65f443dc) $ git --no-pager diff
diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f857827a96f1..f97baef6ee3e 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   metaData = fetchurl {
     name = "meta_data.json";
     url = "https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
-    hash = "sha256-ihPrq/VzFIBnlrKxE2762NpQZzBRk7ylM3Mvg0iJfCE=";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     postFetch = ''
       ${lib.getExe jq} -S ".data" "$out" > normalized
       mv normalized "$out"
@zehuajun ➜ /workspaces/nixpkgs (441c65f443dc) $ nix-shell maintainers/scripts/update.nix --argstr package lark-cli 

Going to be running update for following packages:
 - lark-cli-1.0.58

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - lark-cli-1.0.58: UPDATING ...
 - lark-cli-1.0.58: DONE.

Packages updated!
@zehuajun ➜ /workspaces/nixpkgs (441c65f443dc) $ git --no-pager diff
diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f857827a96f1..77b554db63c9 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.58";
+  version = "1.0.87";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqaxcmzX/79vM2EI8wD4ZAFsUfqWvPAovlpmuDP1IWU=";
+    hash = "sha256-Rxr0XazNqNzxACLuxVEY+wvlxENZGP4GkmBuEAqu7CA=";
   };
 
-  vendorHash = "sha256-M0/Y62Y+M/P1B/YIDjX5bEyB/GKihCWQakTWVd7zvBg=";
+  vendorHash = "sha256-ihPrq/VzFIBnlrKxE2762NpQZzBRk7ylM3Mvg0iJfCE=";
 
   subPackages = [ "." ];
 
@zehuajun ➜ /workspaces/nixpkgs (441c65f443dc) $ 
```
