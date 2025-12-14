From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 14 Dec 2025 12:52:59 +0000
Message-ID: <468537.rc2617050480@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2617050480
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +    unpackPhase = ''
> +      cp ${./libsane-smfp-wrapper.c} libsane-smfp-wrapper.c
> +    '';
> +
> +    postPatch = ''
> +      substitute libsane-smfp-wrapper.c lib.c \
> +        --subst-var-by libsane_smfp_cfg_to "${unpacked}/noarch/libsane-smfp.cfg" \

Maybe .. just maybe .. this can be formulated simpler with `replaceVars`.  I consider a nix attrset more readable in contrast to this shell code.  That would mean that nix would do those replacements and the file with replacements already done is then placed into the derivation.

But that's just my opinion and certainly not more than a suggestion.
