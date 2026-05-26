From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Tue, 26 May 2026 08:15:54 +0000
Message-ID: <516776.rc3302256408@nixpkgs.nixlore.dev>
In-Reply-To: <516776.rc3276452553@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.rc3276452553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3302256408
X-GitHub-Login: ungeskriptet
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

I have switch the Java runtime to a more minimal package
https://github.com/NixOS/nixpkgs/issues/522507#issuecomment-4541696927
