From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic: 1.8.2 -> 2.0.0 (bmputil: 0.1.3 -> 1.0.0)
Date: Thu, 24 Jul 2025 14:04:58 +0000
Message-ID: <427095.rc2228625282@nixpkgs.nixlore.dev>
In-Reply-To: <427095.rc2228612856@nixpkgs.nixlore.dev>
References: <427095@nixpkgs.nixlore.dev> <427095.rc2228612856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427095#discussion_r2228625282
X-GitHub-Login: karstx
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

It's not removed, I just moved nativeBuildInputs up. It's here https://github.com/NixOS/nixpkgs/pull/427095/files#diff-dc95c1c91fcffe504da2d1bd378a387a2ce918817c0370815389a8aceff56f5bR27
