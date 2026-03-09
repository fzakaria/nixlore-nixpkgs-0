From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Mon, 09 Mar 2026 16:38:36 +0000
Message-ID: <481511.rc2906605256@nixpkgs.nixlore.dev>
In-Reply-To: <481511.rc2885119457@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.rc2885119457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2906605256
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
> @@ -9,6 +9,8 @@
>  makeSetupHook {
>    name = "wrap-lua-hook";
>    propagatedBuildInputs = [ makeWrapper ];
> -  substitutions.executable = lua.interpreter;
> -  substitutions.lua = lua;

I wonder how I missed that invalid `@lua@` substitution. It is fixed now.
