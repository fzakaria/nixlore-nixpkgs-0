From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Thu, 18 Jun 2026 10:10:59 +0000
Message-ID: <516776.rc3434958706@nixpkgs.nixlore.dev>
In-Reply-To: <516776.rc3276451368@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.rc3276451368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3434958706
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -1,43 +1,88 @@
> [...]
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r {schema,target/*,templates} $out
> +    cp -r traccar-web/build $out/web
> +    cp -r traccar-web/src/resources/l10n $out/templates/translations

> @SuperSandro2000 I disagree, the package layout is the same as it is currently using the upstream release. Using a different layout would most likely patching of the source code or other shenanigans. Of course it would be nice in theory, but it is out of scope for this PR.

second this. I investigated this for initial packaging, but turns out traccar hard-codes paths consequently requires the [package root as working directory](https://github.com/ungeskriptet/nixpkgs/blob/2c3d3292b66d4034e48b1092d9005325a187ad15/nixos/modules/services/monitoring/traccar.nix#L128).
