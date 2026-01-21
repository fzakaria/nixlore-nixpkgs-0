From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix patchShebangs in the presence of readonly scripts
Date: Wed, 21 Jan 2026 09:46:57 +0000
Message-ID: <462319.rc2711770686@nixpkgs.nixlore.dev>
In-Reply-To: <462319.rc2711709350@nixpkgs.nixlore.dev>
References: <462319@nixpkgs.nixlore.dev> <462319.rc2711709350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462319#discussion_r2711770686
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
> @@ -154,21 +154,28 @@ let
> [...]
> +            for mode in "''${modes[@]}"
>              do
>                target=$out/bin/test-$mode
>                echo "#!/bin/bash" > "$target"
>                echo "echo -n hello" >> "$target"
>                chmod $mode "$target"
> -              if ! [ "$(stat -c %a "$target")" = "$mode" ]; then
> +              if ! [ "$mode" = "$(stat -c %a "$target")" ]; then

it seems somehow that you reviewed an old diff, and this change is already not present?
