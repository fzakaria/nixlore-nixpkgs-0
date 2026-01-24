From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 24 Jan 2026 23:57:11 +0000
Message-ID: <473267.rc2724715335@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2712568990@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2712568990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2724715335
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -60,6 +60,8 @@
>    # https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
>    serviceSupport ? true,
>    tracingSupport ? false,
> +  # Only build client libraries eg, for 32 bit games/applications on a 64 bit host
> +  clientLibOnly ? false,

`withExecutables` is also ambiguous as to what will be made when `false`. Why are we bike-shedding this?
