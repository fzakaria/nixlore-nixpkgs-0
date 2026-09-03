From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Thu, 03 Sep 2026 09:10:52 +0000
Message-ID: <557438.rc3922933050@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3916159384@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3916159384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3922933050
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      pnpm = pnpm_11;
> +      fetcherVersion = 4;
> +      hash = "sha256-eMpoFe+TfD1MVQM4JrXrfgc4MNjkeDT3GAVXJ8sbp/A=";
> +    };

I don't understand `passthru` very well, so I went and looked it up, and the manual says:

> As opposed to most other mkDerivation input attributes, passthru is not passed to the derivation’s [builder executable](https://nixos.org/manual/nix/stable/expressions/derivations.html#attr-builder). Changing it will not trigger a rebuild – it is “passed through”. Its value can be accessed as if it was set inside a derivation.

Is this desired for the frontend? We very much want a rebuild if we change the value. I know that the end result will be the same (it'll rebuild anyway since it's going to get referenced by the build phase) but I don't see any advantages to using `passthru` in this case.
