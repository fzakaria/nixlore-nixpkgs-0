From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] traccar: 6.15.2 -> 6.15.3
Date: Fri, 08 May 2026 18:47:42 +0000
Message-ID: <516776.rc3210689907@nixpkgs.nixlore.dev>
In-Reply-To: <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev> <516776.patch.5a8fac718920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776#discussion_r3210689907
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -1,43 +1,90 @@
> [...]
> +    cp -r traccar-web/build $out/web
> +    cp -r traccar-web/src/resources/l10n $out/templates/translations
> +    makeWrapper ${openjdk}/bin/java $out/bin/traccar \
> +      --add-flags "-jar $out/tracker-server.jar"
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

How is this different from the default update script, currently used by ryan-tm bot?
