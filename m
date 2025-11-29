From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fabric-servers: init at 1.14-1.21.8
Date: Sat, 29 Nov 2025 08:57:16 +0000
Message-ID: <432803.rc2572906162@nixpkgs.nixlore.dev>
In-Reply-To: <432803.rc2560463457@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev> <432803.rc2560463457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803#discussion_r2572906162
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,59 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 $src $out/lib/fabric/server.jar
> +
> +    makeWrapper ${lib.getExe jre} "$out/bin/minecraft-server" \
> +      --append-flags "-jar $out/lib/fabric/server.jar nogui" \
> +      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}

I think the proposed change needs another `\`. As it is right now, the `\` escapes the `"`.
