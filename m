From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Mon, 15 Dec 2025 19:37:28 +0000
Message-ID: <470084.rc2620603458@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2620603458
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    wl-clipboard
> +    imagemagick
> +    wget
> +    python3
> +  ]
> +  ++ lib.optionals (stdenvNoCC.hostPlatform.system == "x86_64-linux") [
> +    gpu-screen-recorder
> +  ];

I just tested the package, and I don't think we need to include any of these in the package itself except for `brightnessctl` and `gpu-screen-recorder`. I have cava on my system and it picks it up from PATH just fine, for example. Not everyone will also be using `cliphist` specifically.

Maybe a `withAllDeps` or similar override could work?
