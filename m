From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:20:08 +0000
Message-ID: <478575.rc2678914925@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678616775@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678616775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678914925
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
> @@ -1,57 +1,57 @@
> [...]
> +        runHook postInstall
> +      '';
> +
> +      nativeBuildInputs = [ undmg ] ++ nativeBuildInputs;
> +
> +      sourceRoot = ".";
> +
> +      meta = (lib.optionalAttrs (args ? meta) args.meta) // {

Really wasn't sure what was the preferred pattern here and also wasn't sure why or if it would be good to use one over the other. I actually started with `meta ? {}`. I saw this pattern used the least when comparing other uses of `extendMkDerivation`. 
I'll probably switch to that then, it seems to most logical to me.
