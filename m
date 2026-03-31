From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Tue, 31 Mar 2026 03:09:10 +0000
Message-ID: <498942.rc3013217538@nixpkgs.nixlore.dev>
In-Reply-To: <498942.rc3007200584@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.rc3007200584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r3013217538
X-GitHub-Login: JamieMagee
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

No, the internal bypasser imports `seleniumbase` and needs Chrome+Xvfb. We don't ship those.  The import is lazy (only fires on a 403), but without the flag it hits a RuntimeError. Setting the flag skips that code path. This is what the upstream lite image does.
