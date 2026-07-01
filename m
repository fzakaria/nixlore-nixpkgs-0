From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 21:56:28 +0000
Message-ID: <537536.rc3509256794@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#discussion_r3509256794
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/makeCmakeContentDeps.nix b/pkgs/by-name/le/lean4/makeCmakeContentDeps.nix
> @@ -0,0 +1,199 @@
> [...]
> +    Extra cmake flags for the download configure (merged after the package's).
> +  */
> +  cmakeFlags ? [ ],
> +}:
> +package.overrideAttrs (
> +  old:
> +  let
> +    pname = old.pname or package.pname or "package";

This seems a bit excessive?
