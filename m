From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Mon, 19 Jan 2026 14:37:24 +0000
Message-ID: <481511.rc2705032231@nixpkgs.nixlore.dev>
In-Reply-To: <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.patch.7b9e4c759583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2705032231
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
> @@ -1,14 +1,14 @@
> [...]
>  }:
>  
>  # defined in trivial-builders
>  # imported as wrapLua in lua-packages.nix and passed to build-lua-derivation to be used as buildInput
>  makeSetupHook {
>    name = "wrap-lua-hook";
> -  propagatedBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = [ pkgsBuildTarget.makeWrapper ];

BTW @Artturin do you think this change could also be a solution for `python3Packages.wrapPython`?
