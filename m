From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 12:30:52 +0000
Message-ID: <433588.c3188287297@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3188287297
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Copying the repo to the store is a small price to pay for that, I think.

To me this doesn't seem like a small price.

@MattSturgeon all of your suggestions sound good to me.

> That said, -E 'with import ../../../.. {}; mkShell { packages = [ <list of packages> ]; }' is much more verbose than -p <list of packages>, so I think we may struggle to get update-script authors & maintainers on board...

I personally wouldn't have a problem with this.  I'd rather the script be explicit about its dependencies.

Removing `nixfmt` from dotnet/update.sh actually breaks it in some cases, because it's run indirectly from dotnet/update.nix which uses a pure shell:
```
  #! nix-shell -i ${runtimeShell} --pure ${drv} --keep UPDATE_NIX_ATTR_PATH
```
In fact, I would prefer if update.sh also used a pure shell.  I just tested this, and it works:
```
diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 46486f9e309a..c5c3a007aae2 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt
+#!nix-shell --pure -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt cacert
 # shellcheck shell=bash
 
 set -Eeuo pipefail
```
