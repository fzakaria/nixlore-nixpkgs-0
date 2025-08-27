From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.quoteArgs
Date: Wed, 27 Aug 2025 14:02:51 +0000
Message-ID: <430131.rc2304039853@nixpkgs.nixlore.dev>
In-Reply-To: <430131.rc2254152705@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev> <430131.rc2254152705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131#discussion_r2304039853
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
> @@ -96,4 +96,14 @@ skawarePackages.buildPackage {
>          execlineb -W test.el
>        '';
>      };
> +
> +  # Flatten a command-line that uses lists for
> +  # execline blocks into the quoted block format.
> +  passthru.quoteArgs =

Using blocks is better yes. I'm not sure if quote is the right terminology for this operation, but not sure. I don't know what it should be called really.

We are converting an Execline like Nix DSL into the argv execline syntax (?).
