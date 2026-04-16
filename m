From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Thu, 16 Apr 2026 12:01:38 +0000
Message-ID: <510466.rc3093010918@nixpkgs.nixlore.dev>
In-Reply-To: <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev> <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#discussion_r3093010918
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,254 @@
> [...]
> +
> +    postInstall =
> +      let
> +        exe =
> +          if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
> +            "$out/bin/t3code"
> +          else
> +            "${buildPackages.t3code}/bin/t3code";

I doubt it can work... Just don't generate shell completions if we are cross-compiling, this is what we do everywhere
