From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 06:23:48 +0000
Message-ID: <425221.rc2206508907@nixpkgs.nixlore.dev>
In-Reply-To: <425221@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206508907
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      threadexio
> +    ];
> +    mainProgram = "minecraft-server";
> +  };

```suggestion
  meta = {
    description = "Modular, lightweight mod loader for Minecraft";
    homepage = "https://fabricmc.net";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [
      threadexio
    ];
    mainProgram = "minecraft-server";
  };
```
About platforms: does the upstream support MacOS? (`platforms.unix` doesn't include it btw)
