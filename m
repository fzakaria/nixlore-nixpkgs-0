From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: refactor
Date: Mon, 02 Feb 2026 20:36:55 +0000
Message-ID: <483391.rc2756051735@nixpkgs.nixlore.dev>
In-Reply-To: <483391.patch.6a02b0388d8e@nixpkgs.nixlore.dev>
References: <483391@nixpkgs.nixlore.dev> <483391.patch.6a02b0388d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483391#discussion_r2756051735
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -47,43 +70,29 @@ let
> [...]
> -
> -  node_modules = stdenv.mkDerivation {
> +  # build node modules in derivation to handle @codemirror dependencies
> +  bunDeps = stdenv.mkDerivation {
>      inherit (finalAttrs) src version;
>      pname = "surrealist-node_modules";
> -    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
> -      "GIT_PROXY_COMMAND"

My ISP is suck and I am getting an error from bun without proxy. I would like proxy variables back
