From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: fix wrapper
Date: Sun, 28 Dec 2025 16:42:08 +0000
Message-ID: <474826.rc2649805048@nixpkgs.nixlore.dev>
In-Reply-To: <474826.rc2649800476@nixpkgs.nixlore.dev>
References: <474826@nixpkgs.nixlore.dev> <474826.rc2649800476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474826#discussion_r2649805048
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
> @@ -20,6 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    substituteInPlace src/core.c/CompUnit/Repository/Installation.rakumod \
> +      --subst-var out
> +  '';
> +
> +  patches = [
> +    ./rakudo-plain-wrapper.patch
> +  ];

Doesn't make sense, `replaceVars` combined with `placeholder "out"` will give the store path of the new patch file and not that of rakudo.
