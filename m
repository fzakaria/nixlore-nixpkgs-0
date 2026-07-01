From: "zehuajun" <zehuajun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: add updateScript
Date: Wed, 01 Jul 2026 14:31:40 +0000
Message-ID: <537416.c4856327798@nixpkgs.nixlore.dev>
In-Reply-To: <537416@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416#issuecomment-4856327798
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested.

```bash
@zehuajun ➜ /workspaces/nixpkgs (lark-cli-updater) $ nix-shell maintainers/scripts/update.nix --argstr package lark-cli

Going to be running update for following packages:
 - lark-cli-1.0.58

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - lark-cli-1.0.58: UPDATING ...
 - lark-cli-1.0.58: DONE.

Packages updated!

@zehuajun ➜ /workspaces/nixpkgs (lark-cli-updater) $ git --no-pager diff

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index f66bfc037c7a..62b29987c755 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.58";
+  version = "1.0.62";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqaxcmzX/79vM2EI8wD4ZAFsUfqWvPAovlpmuDP1IWU=";
+    hash = "sha256-8I77E8vdeTDQ1P1uMeVOhKc7vEooBObEVtrfdbtV76E=";
   };
 
   vendorHash = "sha256-M0/Y62Y+M/P1B/YIDjX5bEyB/GKihCWQakTWVd7zvBg=";
@@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
     let
       metaDataRaw = fetchurl {
         name = "meta_dataraw.json";
-        url = "https://web.archive.org/web/20260626061256/https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
-        hash = "sha256-W6KOtDW6gkZIqGa0A5QL0rVjVkRjM+gwW4S3AddPN1M=";
+        url = "https://web.archive.org/web/20260701140952/https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
+        hash = "sha256-abzSjGexk1CutlY0daauitr8IgAwtDy2MzZxtShTgwE=";
       };
 
       metaData =
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
     "-s"
     "-w"
     "-X github.com/larksuite/cli/internal/build.Version=v${finalAttrs.version}"
-    "-X github.com/larksuite/cli/internal/build.Date=2026-06-01"
+    "-X github.com/larksuite/cli/internal/build.Date=2026-07-01"
   ];
 
   passthru.updateScript = ./update.sh;


@zehuajun ➜ /workspaces/nixpkgs (lark-cli-updater) $ nix-build -A lark-cli
these 3 derivations will be built:
  /nix/store/7xb7s3byqpzwgysrrpdydp82xwjvl7mf-meta_dataraw.json.drv
  /nix/store/ll40wy3ki8vrzp4wlwai09zs64cydahr-meta_data.json.drv
  /nix/store/53lk97hsbzdp10shmy74v0zmysrzjmqd-lark-cli-1.0.62.drv
these 4 paths will be fetched (430.7 KiB download, 1.1 MiB unpacked):
  /nix/store/bzm6nb8fx5p005bygrarn48i6qy1ir3a-jq-1.8.1
  /nix/store/q0pj1dw2nr57y6b4pqljklf0hy20alfj-jq-1.8.1-bin
  /nix/store/3vavalljj18drsycygl361zqz4rryygd-jq-1.8.1-dev
  /nix/store/4z1k9vq4dgzsa8ifbmdgv1y7wqdqq234-oniguruma-6.9.10-lib
copying path '/nix/store/4z1k9vq4dgzsa8ifbmdgv1y7wqdqq234-oniguruma-6.9.10-lib' from 'https://cache.nixos.org'...
building '/nix/store/7xb7s3byqpzwgysrrpdydp82xwjvl7mf-meta_dataraw.json.drv'...
copying path '/nix/store/bzm6nb8fx5p005bygrarn48i6qy1ir3a-jq-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q0pj1dw2nr57y6b4pqljklf0hy20alfj-jq-1.8.1-bin' from 'https://cache.nixos.org'...
structuredAttrs is enabled
copying path '/nix/store/3vavalljj18drsycygl361zqz4rryygd-jq-1.8.1-dev' from 'https://cache.nixos.org'...

trying https://web.archive.org/web/20260701140952/https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v1.0.62
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 973.0k   0 973.0k   0      0  1.32M      0                              0
building '/nix/store/ll40wy3ki8vrzp4wlwai09zs64cydahr-meta_data.json.drv'...
building '/nix/store/53lk97hsbzdp10shmy74v0zmysrzjmqd-lark-cli-1.0.62.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/62gxl9lz04dlnx49w2lbqlilni5y84wc-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
buildPhase completed in 4 minutes 18 seconds
Running phase: checkPhase
ok      github.com/larksuite/cli        0.268s
checkPhase completed in 3 minutes 35 seconds
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62
shrinking /nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62/bin/lark-cli
checking for references to /build/ in /nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62...
patching script interpreter paths in /nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62
stripping (with command strip and flags -S -p) in  /nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62/bin
/nix/store/xrj6znmhbdzk7n7q8cagkgsdc50yz94w-lark-cli-1.0.62
@zehuajun ➜ /workspaces/nixpkgs (lark-cli-updater) $ ls
CONTRIBUTING.md  COPYING  README.md  ci  default.nix  doc  flake.nix  lark-cli.log  lib  maintainers  modules  nixos  pkgs  result  shell.nix
@zehuajun ➜ /workspaces/nixpkgs (lark-cli-updater) $ ./result/bin/lark-cli --version
lark-cli version v1.0.62
```
