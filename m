From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Sat, 19 Jul 2025 07:04:24 +0000
Message-ID: <426525.rc2217179887@nixpkgs.nixlore.dev>
In-Reply-To: <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2217179887
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      gtk3 # for crate gtk-sys
> +    ])
> +    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
> +      clang # for crate coreaudio-sys
> +    ]);
> +
> +  # for crate coreaudio-sys
> +  LIBCLANG_PATH = lib.optionalString stdenv.hostPlatform.isDarwin "${lib.getLib llvmPackages.libclang}/lib";

use rustPlatform.bindgenHook
