From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 05 Jun 2026 19:30:40 +0000
Message-ID: <519448.rc3364908282@nixpkgs.nixlore.dev>
In-Reply-To: <519448.rc3361332014@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.rc3361332014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3364908282
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    buildPhase = ''
> +      magick xc:none -page Letter empty.pdf
> +    '';
> +    installPhase = ''
> +      mkdir $out
> +      mv empty.pdf $out/empty.pdf
> +    '';
> +  };

There's already precedent for helper/test derivations living in the main package set in the form of `emptyFile` and `emptyDirectory`.
