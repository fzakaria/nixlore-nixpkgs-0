From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Mon, 21 Sep 2026 15:33:27 +0000
Message-ID: <565284.rc4063687731@nixpkgs.nixlore.dev>
In-Reply-To: <565284.patch.faa907cba14e@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.patch.faa907cba14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4063687731
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -60,9 +60,35 @@ buildGoModule {
> [...]
> +    '';
> +    postBuild = (oldAttrs.postBuild or "") + ''
> +      cp go.mod go.sum vendor/
> +    '';
> +  };
> +
> +  preBuild = ''
> +    if [ -d vendor ]; then

Isn't `vendor` always present?
