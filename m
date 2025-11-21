From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtvirtualkeyboard: cap build parallelism to 4
Date: Fri, 21 Nov 2025 14:40:44 +0000
Message-ID: <463753.rc2549984322@nixpkgs.nixlore.dev>
In-Reply-To: <463753.patch.a9a250b78db3@nixpkgs.nixlore.dev>
References: <463753@nixpkgs.nixlore.dev> <463753.patch.a9a250b78db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463753#discussion_r2549984322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
> @@ -16,4 +16,8 @@ qtModule {
>      hunspell
>    ];
>    nativeBuildInputs = [ pkg-config ];
> +  preBuild = ''
> +    # Max 4 cores as workaround for https://github.com/NixOS/nixpkgs/issues/463706

I think this pattern is easier to understand https://github.com/NixOS/nixpkgs/blob/74a942bf9feeb335e52eacff5b0b5497628ef20c/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix#L148-L153
