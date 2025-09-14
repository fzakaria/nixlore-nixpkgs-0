From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Sun, 14 Sep 2025 02:12:24 +0000
Message-ID: <440963.rc2347076678@nixpkgs.nixlore.dev>
In-Reply-To: <440963.rc2346839813@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev> <440963.rc2346839813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#discussion_r2347076678
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -13,35 +13,94 @@
> [...]
> +              "-DUSE_RTTI=0"
> +              "-DPORTABLE=1"
> +            ];
> +          outputs = [ "out" ];
> +          preInstall = "";
> +          postPatch = ''
> +            # Fix gcc-13 build failures due to missing <cstdint> and
> +            # <system_error> includes, fixed upstyream sice 8.x

I had copied this from upstream, turns out we do not need the modified postPatch so I removed it.
