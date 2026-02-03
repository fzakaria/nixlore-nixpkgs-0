From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: refactor
Date: Tue, 03 Feb 2026 14:48:39 +0000
Message-ID: <483391.rc2759471098@nixpkgs.nixlore.dev>
In-Reply-To: <483391.rc2756051735@nixpkgs.nixlore.dev>
References: <483391@nixpkgs.nixlore.dev> <483391.rc2756051735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483391#discussion_r2759471098
X-GitHub-Login: smissingham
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

Sorry, I couldn't find docs on how this works and forgot to come back to it. 

Restored it, are you able to confirm it works? I can't test
