From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 03:53:08 +0000
Message-ID: <480103.rc2700606718@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698727522@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698727522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700606718
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +        enableUpdates = false;
> +        cudaSupport = true;
> +      };
> +    };
>    };
> 
> +  meta = unwrapped.meta // {
> +    mainProgram = pname;

Ordinarily, you shouldn't use pname here but buildFHSEnv is actually one of the rare exceptions where you should as the binary name is always equal to the pname.

It does this by default though and setting it is only necessary because you override meta entirely. I'd recommend you just selectively inherit attrs from `pixinsight.meta` instead. That's cleaner anyway as it doesn't leak generated meta attrs.
