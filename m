From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Sat, 17 Oct 2026 01:43:57 +0000
Message-ID: <569222.rc4300776631@nixpkgs.nixlore.dev>
In-Reply-To: <569222.rc4300517064@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev> <569222.rc4300517064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#discussion_r4300776631
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sping/package.nix b/pkgs/by-name/sp/sping/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-25JrJrMyVx3GGC7PzKaF3bSR3dcr5zNrrfqCyh4Hk+8=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Reads the host's interfaces with /sbin/ifconfig: fails in the sandbox.

It shouldn't: the Darwin sandbox only lets the build's inputs run, so /sbin/ifconfig could not start. 

The recipe now points it at the ifconfig from darwin.network_cmds in postPatch (as iproute2mac does), and the skip is gone. 

I have no Darwin builder, so I could only check x86_64-linux. Could someone (@sheeeng ?) run nixpkgs-review on aarch64-darwin again?
Thanks for all.
