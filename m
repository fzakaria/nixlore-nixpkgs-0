From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 00:43:19 +0000
Message-ID: <549947.rc3762789953@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752085654@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752085654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762789953
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +    lib.recursiveUpdate cfg.settings { models = (cfg.settings.models or { }) // generatedModels; }
> +  );
> +
> +  # Options shared between the backend defaults layer and individual models.
> +  # At the backend level they get real `mkOption` defaults.
> +  # In each model, backend-level values are pushed in via `mkDefault` so
> +  # explicit per-model assignments (normal priority) naturally win.
> +  sharedOptions = {

If you mean importing the global defaults from llama-cpp settings instead of setting them here that would be awkward. (involving a working llama-cpp config that is enable = false, that feels like its against some guideline)
Funnily enough I "heavily referenced" old the llama-cpp module for generating commands.

It turns out i was referancing pre https://github.com/NixOS/nixpkgs/pull/528626 llama-cpp module. 
In the meanwhile they updated the logic so ill update the logic here when i come around to it.

ignore all further comments about discussing architecture (i did not reply sequentially )
