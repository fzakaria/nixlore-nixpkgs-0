From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 06:21:22 +0000
Message-ID: <425221.rc2206503870@nixpkgs.nixlore.dev>
In-Reply-To: <425221@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206503870
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 $src $out/lib/fabric/server.jar
> +
> +    makeWrapper ${getExe jre} "$out/bin/minecraft-server" \
> +      --append-flags "-jar $out/lib/fabric/server.jar nogui" \
> +      ${optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${makeLibraryPath [ udev ]}"}

```suggestion
      ${lib.optionalString stdenvNoCC.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
```
