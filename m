From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 08:17:07 +0000
Message-ID: <549947.rc3764709325@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752085654@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752085654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3764709325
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

I see.

Yeah although that config only defines `host` and `port` explicitly for the submodule type.

We could move that definition out to a separate file and import it here too.
We could also consider adding more explicit options like you've done with `threads` etc. The downside of being very explicit and putting validation is if the flags/settings change name or validation we'd need to adjust the nix definitions too.
