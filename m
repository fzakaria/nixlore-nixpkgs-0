From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic: 1.8.2 -> 2.0.0 (bmputil: 0.1.3 -> 1.0.0)
Date: Fri, 25 Jul 2025 14:07:40 +0000
Message-ID: <427095.rc2231178285@nixpkgs.nixlore.dev>
In-Reply-To: <427095.rc2228612856@nixpkgs.nixlore.dev>
References: <427095@nixpkgs.nixlore.dev> <427095.rc2228612856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427095#discussion_r2231178285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -5,27 +5,39 @@
> [...]
> -    install -Dm 444 ${blackmagic.src}/driver/99-blackmagic.rules $out/lib/udev/rules.d/99-blackmagic.rules
> +    install -Dm 444 ${blackmagic.src}/driver/99-blackmagic-plugdev.rules $out/lib/udev/rules.d/99-blackmagic-plugdev.rules
>    '';
>  
> +  doCheck = false; # fails at least 1 test
> +
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  nativeBuildInputs = [ udevCheckHook ];

It would be better to be in `nativeInstallCheckInputs` I guess
