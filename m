From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sat, 17 Jan 2026 03:49:07 +0000
Message-ID: <480103.rc2700604539@nixpkgs.nixlore.dev>
In-Reply-To: <480103.rc2698718683@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.rc2698718683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700604539
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +        cudatoolkit
> +        cudnn
> +      ]
> +    );
> +
> +  extraInstallCommands = ''
> +    # Provide second binary matching upstream CLI command (`PixInsight`)
> +    ln -s $out/bin/{${pname},${appname}}

Meh. While the need to offer those names as part of the overrideAttrs API is questionable, I don't think it hurts.

(Please mark non-blocking nitpicks as such.)
