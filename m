From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852cu: init at `15788c8`
Date: Wed, 03 Sep 2025 17:46:03 +0000
Message-ID: <439899.rc2319734282@nixpkgs.nixlore.dev>
In-Reply-To: <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
References: <439899@nixpkgs.nixlore.dev> <439899.patch.0af2992063ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439899#discussion_r2319734282
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852cu/default.nix b/pkgs/os-specific/linux/rtl8852cu/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ++ kernel.moduleBuildDependencies;
> +  hardeningDisable = [
> +    "pic"
> +    "format"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./Makefile \

Looks like it would be easier to just not use `make install` and do it manually? All we actually want it to do is install a single file, right?
