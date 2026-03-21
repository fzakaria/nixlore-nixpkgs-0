From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Sat, 21 Mar 2026 19:34:05 +0000
Message-ID: <499538.rc2970053644@nixpkgs.nixlore.dev>
In-Reply-To: <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2970053644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +        supportedArches = [
> +          "x86_64"
> +          "x86_32"
> +          "aarch64"
> +        ];
> +        isSupportedArch = platform: lib.any (arch: lib.hasPrefix arch platform) supportedArches;
> +      in
> +      lib.filter isSupportedArch mono.meta.platforms;

This is a bit complex but oh well. I would just replace it with a static list.
