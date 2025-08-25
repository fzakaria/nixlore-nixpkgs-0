From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 13:53:14 +0000
Message-ID: <436766.rc2298175979@nixpkgs.nixlore.dev>
In-Reply-To: <436766.r3151549711@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.r3151549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298175979
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp -a *.ttf $out/share/fonts/truetype/
> +  '';
> +
> +  sourceRoot = ".";
> +  unpackCmd = ''
> +    ttfName=$(basename $(stripHash $curSrc))
> +    cp $curSrc ./$ttfName
> +  '';

Nit: could you move this before `installPhase`? It doesn't really make sense for the unpack command to be defined after the installation phase.
