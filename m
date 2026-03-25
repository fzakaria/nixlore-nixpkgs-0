From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 20:21:08 +0000
Message-ID: <503470.rc2990826243@nixpkgs.nixlore.dev>
In-Reply-To: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2990826243
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      "--disable-install-strip"
> +    ]
> +    ++ lib.optional stdenv.targetPlatform.isDarwin [
> +      # configs in mozconfig-macos
> +      "--enable-strip"
> +      "--enable-nss-mar"
> +      "--disable-update-agent"
> +    ];

Please use the structured `toCommandLineGNU` here.
