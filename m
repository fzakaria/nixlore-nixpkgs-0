From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Wed, 20 May 2026 19:00:06 +0000
Message-ID: <516776.rc3276452553@nixpkgs.nixlore.dev>
In-Reply-To: <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3276452553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -1,43 +1,88 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r {schema,target/*,templates} $out
> +    cp -r traccar-web/build $out/web
> +    cp -r traccar-web/src/resources/l10n $out/templates/translations
> +    makeWrapper ${openjdk}/bin/java $out/bin/traccar \

Can we use a minimal jdk?
