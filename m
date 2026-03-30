From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Mon, 30 Mar 2026 02:17:36 +0000
Message-ID: <498942.rc3007200584@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3007200584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          python3Packages.python
> +          unrar-free
> +        ]
> +      } \
> +      --set PYTHONPATH "$out/share:$program_PYTHONPATH" \
> +      --set USING_EXTERNAL_BYPASSER true \

Why do we set `USING_EXTERNAL_BYPASSER=true` by default? And shouldn't that be part of the module rather than the package?
