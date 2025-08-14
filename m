From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:16:27 +0000
Message-ID: <433363.rc2275591184@nixpkgs.nixlore.dev>
In-Reply-To: <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275591184
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # Use makeWrapper to create an executable script in $out/bin.
> +    # This script will call java with the correct JAR file.
> +    makeWrapper ${jdk}/bin/java $out/bin/ohsome-planet \
> +      --add-flags "-jar $out/lib/ohsome-planet.jar"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

Add `nix-update-script`
