From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 08:45:56 +0000
Message-ID: <438633.rc2416024011@nixpkgs.nixlore.dev>
In-Reply-To: <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2416024011
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
> @@ -1,151 +1,196 @@
> [...]
> -    mkdir -p "$out/lib"
> +      --replace-fail "/opt/viber/" "$out/opt/viber/"
> +  ''
> +  # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
> +  + ''
>      ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/opt/viber/lib/libxml2.so.2"
> +
> +    runHook postInstall

These lines are irrelevant and should be reverted.
