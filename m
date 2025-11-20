From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Thu, 20 Nov 2025 09:46:37 +0000
Message-ID: <445206.rc2545153394@nixpkgs.nixlore.dev>
In-Reply-To: <445206.patch.d833743df4ff@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.patch.d833743df4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2545153394
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "raven-ml";
> +    repo = "raven";
> +    tag = finalAttrs.version;
> +    hash = "sha256-8OIlmJ6iaeNj5DnKSvFEBljyMgDj0dh8DCq4esk68Bc=";
> +  };
> +
> +  # remove docs to prevent pulling unnecessary dependencies during check phase
> +  postUnpack = ''

I was originally planning to do this in pre check phase but post unpack might be a better choice since we can avoid building book and www from the very beginning
