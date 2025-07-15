From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:36:22 +0000
Message-ID: <425221.rc2206673484@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206508907@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206508907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206673484
X-GitHub-Login: threadexio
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

You are right about the `platforms`. Since this is compiled java code, it runs anywhere the JVM runs. In this case, I see no indication anywhere in the upstream that MacOS or even Windows for that matter is not supported, though I don't have any machines with MacOS to test this.
