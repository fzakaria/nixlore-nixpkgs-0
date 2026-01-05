From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: clean up, adopt & 6.40 -> 6.90-1
Date: Mon, 05 Jan 2026 18:04:30 +0000
Message-ID: <477193.rc2662371833@nixpkgs.nixlore.dev>
In-Reply-To: <477193.patch.0503f328ad15@nixpkgs.nixlore.dev>
References: <477193@nixpkgs.nixlore.dev> <477193.patch.0503f328ad15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477193#discussion_r2662371833
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
> @@ -1,174 +1,155 @@
> [...]
> -      ./autogen.sh --prefix=$out --enable-progpath=$out/bin
> -      make
> -    )
> +  configurePhase = ''
> +    runHook preConfigure
> +    for i in cmdtocanonij2 cmdtocanonij3 cnijbe2 lgmon3 rastertocanonij tocanonij tocnpwg; do
> +      cd $i
> +      configureFlags="--build=${stdenv.buildPlatform.config}"

does anything reset this variable again, or do we just keep concatenating during each loop iteration?
