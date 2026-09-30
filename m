From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: init at 0.22.3
Date: Wed, 30 Sep 2026 18:07:37 +0000
Message-ID: <559701.rc4147791598@nixpkgs.nixlore.dev>
In-Reply-To: <559701.rc4147508328@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev> <559701.rc4147508328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701#discussion_r4147791598
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ];
> +  buildFeatures = [ "packaged-but-distribution" ];
> +
> +  cargoTestFlags = [
> +    "-p"
> +    "but"
> +  ];
> +  checkFlags = lib.concatMap (t: [ "--skip=${t}" ]) [

It makes sense. I'm creating a list for each test and flattening it after with `concatMap` whereas `lib.map` goes straight to the point, thanks for the catch. I'll change it as soon as I get the chance. Hard to edit on GitHub Mobile 😅
