From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Thu, 27 Nov 2025 12:37:43 +0000
Message-ID: <463358.rc2568472643@nixpkgs.nixlore.dev>
In-Reply-To: <463358.rc2564434009@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev> <463358.rc2564434009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#discussion_r2568472643
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -289,30 +304,51 @@ in
> [...]
> +          ''}
>  
> -        if [ $failed != 0 ]; then
> -          echo "error: $failed out of $total attempted model downloads failed" >&2
> -          exit 1
> -        fi
> -      '';
> +          '${parallel}' --tag '${ollama}' pull ::: ${lib.escapeShellArgs cfg.loadModels}

Yes; it works. I tested `parallel`, and it appears to be a no-op if there aren't any arguments after the `:::`.
