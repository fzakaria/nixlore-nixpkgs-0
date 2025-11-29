From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: remove `acceleration` option in favor of setting `package`
Date: Sat, 29 Nov 2025 04:53:10 +0000
Message-ID: <466004.rc2572802213@nixpkgs.nixlore.dev>
In-Reply-To: <466004.rc2572293433@nixpkgs.nixlore.dev>
References: <466004@nixpkgs.nixlore.dev> <466004.rc2572293433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466004#discussion_r2572802213
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -8,7 +8,7 @@ let
>    inherit (lib) literalExpression types;
>  
>    cfg = config.services.ollama;
> -  ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
> +  ollama = lib.getExe cfg.package;

> Is this really needed?

No.

> Used more than once?

Yes; it's used in both the ollama service and the model loader service script. If there are any new services, it could plausibly be used even more.

> I guess this can be merged in the line down there?

I'm not sure I understand. If you mean inlining the definition at the places it's used, that's how it was before. If you would prefer this change to be removed/reverted, I'll do so. It was a passing refactor; I'm not attached.
