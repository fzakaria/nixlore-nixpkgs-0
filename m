From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Mon, 10 Aug 2026 00:25:13 +0000
Message-ID: <453642.rc3745808536@nixpkgs.nixlore.dev>
In-Reply-To: <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r3745808536
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -1,104 +1,101 @@
> [...]
> +        useful to catch up on missed runs of the service when the
> +        system was powered down.
> +      '';
>      };
>  
> +    options = mkOption {
> +      default = "";
> +      example = "--max-freed $((64 * 1024**3))";

This argument is interpolated into the ExecStart= line, which I don't think interprets `$(())`.
Either way, should consider accepting a list and using the corresponding escape function, and keeping a single string as a fallback.
