From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Mon, 29 Sep 2025 05:59:49 +0000
Message-ID: <446990.rc2386790646@nixpkgs.nixlore.dev>
In-Reply-To: <446990.rc2386394351@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.rc2386394351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386790646
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -86,43 +132,23 @@ let
> [...]
> +    args
> +    // {
> +      inherit pname;
> +
> +      meta = meta // {
> +        mainProgram = args.binaryName;
> +      };
> +    }

Note that these are technically args that the package is called with. At least the `pname` arg is actually used by the drv.
