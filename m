From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Wed, 18 Nov 2026 22:34:58 +0000
Message-ID: <580724.rc4621801371@nixpkgs.nixlore.dev>
In-Reply-To: <580724.rc4432581915@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev> <580724.rc4432581915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#discussion_r4621801371
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama-cpu/package.nix b/pkgs/by-name/ol/ollama-cpu/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ...
> +}@args:
> +
> +ollama.override (
> +  {
> +    acceleration = false;
> +  }
> +  // removeAttrs args [ "ollama" ]

Using `removeAttrs args [ "ollama" ]` prevents the injected `ollama` package reference itself from being passed into `ollama.override`, which would otherwise corrupt the override attribute set or cause an evaluation error/infinite recursion. 

This ensures we strip out the package dependency while still cleanly forwarding any custom caller-supplied overrides down to the underlying package.
