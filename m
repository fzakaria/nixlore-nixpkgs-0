From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 19:00:52 +0000
Message-ID: <452275.rc2433645344@nixpkgs.nixlore.dev>
In-Reply-To: <452275.r3341850407@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.r3341850407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2433645344
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/grammars.nix b/pkgs/by-name/he/helix/grammars.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      # Strip failed on darwin: strip: error: symbols referenced by indirect symbol table entries that can't be stripped
> +      fixupPhase = lib.optionalString stdenv.isLinux ''
> +        runHook preFixup
> +        $STRIP $out/$NAME.so
> +        runHook postFixup
> +      '';
> +    };

Should probably add a meta block and mark it as broken on static. I also wonder what licenses each of the grammars are distributed under.
