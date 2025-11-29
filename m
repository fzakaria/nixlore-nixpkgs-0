From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fabric-servers: init at 1.14-1.21.8
Date: Sat, 29 Nov 2025 09:05:51 +0000
Message-ID: <432803.rc2572909153@nixpkgs.nixlore.dev>
In-Reply-To: <432803.rc2560465670@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev> <432803.rc2560465670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803#discussion_r2572909153
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --append-flags "-jar $out/lib/fabric/server.jar nogui" \
> +      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
> +
> +    runHook postInstall
> +  '';
> +
> +  preferLocalBuild = true;
> +

This package does not actually build anything. It downloads a JAR and write a shell script. The `minecraft-servers` package (which does the same) also sets this flag.

https://github.com/NixOS/nixpkgs/blob/943f13137bea31918cb78e46681085f6424be045/pkgs/games/minecraft-servers/derivation.nix#L19

When is this flag supposed to be used?
