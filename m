From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 03:38:09 +0000
Message-ID: <559941.rc3942844768@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3941245879@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3941245879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3942844768
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    alsa-lib
> +    libpulseaudio
> +    pipewire
> +    zlib
> +  ];
> +
> +  preBuild = ''
> +    export HOME="$TMPDIR/home"

Fixed in 8281ab237. I replaced the manual temporary Cargo home setup with `writableTmpDirAsHomeHook` and `cargoSetupHook`.

Thanks for the suggestion. I reviewed the relevant nixpkgs patterns and updated the derivation accordingly.
