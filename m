From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sat, 18 Oct 2025 14:23:31 +0000
Message-ID: <442841.rc2442442905@nixpkgs.nixlore.dev>
In-Reply-To: <442841.rc2383023723@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.rc2383023723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2442442905
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    repo = "thumbor";
> +    tag = version;
> +    hash = "sha256-Q1KVaF++Ds5r5L0bbJIHUNUf62nvS2qKrYRjaC3DKHs=";
> +
> +    # Fix fetch on Darwin. See https://github.com/thumbor/thumbor/pull/1754
> +    postFetch = ''
> +      rm "$out/tests/fixtures/images/alabama1_ap620é.jpg"
> +    '';

Yeah I’m not sure why this happens. This will be fixed in the next release anyway since the extra file was removed upstream. I’ve disabled all the failing tests.
