From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 14:06:45 +0000
Message-ID: <514876.rc3227055340@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3226738217@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3226738217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3227055340
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/BenjaminJurke/cohomCalg/compare/v${finalAttrs.version}..7aa864b5655c91eb2afc79c419bbf2bf8a4f791b.patch";
> +      hash = "sha256-AHLDwNK34NINbR6mH7K27l2riGhouSYU9wteTDR14Rw=";
> +    })

I think this commit: https://github.com/BenjaminJurke/cohomCalg/commit/865f0f7cc4bcafd5d999adfd06fda14deb521c06 is the only essential one to grab.

If we don't need the newer `patchutils`'s features then I think keeping it at `fetchpatch` is fine, especially keeping https://github.com/NixOS/nixpkgs/issues/257446 in mind.
