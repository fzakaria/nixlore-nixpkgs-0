From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Thu, 21 May 2026 07:31:01 +0000
Message-ID: <516776.rc3279407687@nixpkgs.nixlore.dev>
In-Reply-To: <516776.rc3276451368@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.rc3276451368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3279407687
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

Can you please elaborate what you mean by "a more standard layout"?
This is a java application, relying on specific relative paths being present in it's working directory.
