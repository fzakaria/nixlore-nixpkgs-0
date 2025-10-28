From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 10:58:45 +0000
Message-ID: <456155.rc2469060179@nixpkgs.nixlore.dev>
In-Reply-To: <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469060179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libXcursor
> +    pango
> +    gtkmm3
> +    sqlite
> +  ];
> +
> +  postPatch = ''
> +    patch -p1 -d lib/vst3sdk/vstgui4/ < ${./cairographicscontext.patch}

Could you explain a bit more about this patch? Have you tried to contribute it upstream? If so, how were the responses? What problem does this patch resolves? Is this problem too specific for NixOS?

Also, are you aware of the `stripLen`, `relative` arguments of `fetchpatch`? Maybe you could use them instaed and do use the `patches` argument to `mkDerivation`.
