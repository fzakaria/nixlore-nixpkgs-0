From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 23:20:05 +0000
Message-ID: <481455.rc4531801669@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4491677185@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4491677185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4531801669
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    patchelf $gui/bin/cfait-gui --add-rpath "${
> +      lib.makeLibraryPath [
> +        wayland
> +        libx11
> +        libxcursor
> +        libxi
> +        libxkbcommon
> +      ]

I don’t think that there is any explicit documentation in Iced regarding this other than this file: https://github.com/iced-rs/iced/blob/8ff48c42b0d5188223501ea1ccc506fd5beaf36a/DEPENDENCIES.md

I noticed in the output when starting the application that the backend wasn’t used so I went grepping around the code.
