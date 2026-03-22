From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet/update.nix: fix update of sdk without bootstrap
Date: Sun, 22 Mar 2026 23:36:03 +0000
Message-ID: <502343.c4107212136@nixpkgs.nixlore.dev>
In-Reply-To: <502343@nixpkgs.nixlore.dev>
References: <502343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502343#issuecomment-4107212136
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff ignoring whitespace:

```patch
diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index aa37f6ea8ee4..405544975f9c 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -57,7 +57,8 @@ let
     lib.path.removePrefix root path;
 
 in
-writeScript "update-dotnet-vmr.sh" ''
+writeScript "update-dotnet-vmr.sh" (
+  ''
     #! ${nix}/bin/nix-shell
     #! nix-shell -i ${runtimeShell} --pure ${drv} --keep UPDATE_NIX_ATTR_PATH
     set -euo pipefail
@@ -182,7 +183,8 @@ writeScript "update-dotnet-vmr.sh" ''
                 "artifactsUrl": $_1,
                 "artifactsHash": $_2,
             }' > "${toOutputPath releaseInfoFile}"
-
+  ''
+  + lib.optionalString (bootstrapSdkFile != null) ''
     updateSDK() {
         ${lib.escapeShellArg (toOutputPath ./update.sh)} \
             -o ${lib.escapeShellArg (toOutputPath bootstrapSdkFile)} --sdk "$1" >&2
@@ -194,7 +196,9 @@ writeScript "update-dotnet-vmr.sh" ''
     else
         exit 1
     fi
-
+  ''
+  + ''
         $(nix-build -A $UPDATE_NIX_ATTR_PATH.fetch-deps --no-out-link) >&2
     )
-''
+  ''
+)
```
