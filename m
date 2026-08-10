From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Mon, 10 Aug 2026 18:03:07 +0000
Message-ID: <549947.rc3752085654@nixpkgs.nixlore.dev>
In-Reply-To: <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3752085654
X-GitHub-Login: 06kellyjac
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

realistically I'd want this to end up in the llama-cpp module and then we can import shared options from there but this'll be a good start
