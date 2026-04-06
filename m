From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: init at 0.2.73
Date: Mon, 06 Apr 2026 16:41:58 +0000
Message-ID: <504922.rc3040512070@nixpkgs.nixlore.dev>
In-Reply-To: <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
References: <504922@nixpkgs.nixlore.dev> <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504922#discussion_r3040512070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexa/package.nix b/pkgs/by-name/ne/nexa/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +      let
> +        platformDir =
> +          {
> +            x86_64-linux = "linux_x86_64";
> +            aarch64-linux = "linux_arm64";
> +            aarch64-darwin = "macos_arm64";
> +          }
> +          .${stdenv.hostPlatform.system};

This is missing an or throw unsupported system as otherwise other systems receive a syntax error
