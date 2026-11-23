From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Mon, 23 Nov 2026 17:20:12 +0000
Message-ID: <584346.rc4669339376@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4669339376
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> +        inherit (hyphen) src version meta;
> +        installPhase = ''
> +          runHook preInstall
> +          make install-hyphDATA
> +          runHook postInstall
> +        '';
> +      }
> +      // {

This replaces all of meta with just the description. What you want to do instead is set `meta = hyphen.meta // { ... }` _inside_ the `makeDerivation`.
