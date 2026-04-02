From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 18:21:48 +0000
Message-ID: <501334.rc3029614850@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029614850
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,11 +107,36 @@ stdenv.mkDerivation rec {
> [...]
> +  #         echo "$i in $j: --------------------------------"
> +  #         grep -r "''${!i}" "''${!j}" || true
> +  #       fi
> +  #     done
> +  #   done
> +  postFixup = ''
> +    remove-references-to -t "$bin" -t "$dev" -t "$doc" -t "$man" $(find "$out"/lib -type f -name 'libmpi${libExt}*')
> +    remove-references-to -t "$dev" -t "$doc" -t "$man" $(find "$bin"/bin -type f)

```suggestion
    remove-references-to -t "''${outputDev}" -t "''${outputDoc}" -t "''${outputMan}" $(find "$out"/lib -type f -name 'libmpi${libExt}*')
    remove-references-to -t "''${outputDev}" -t "''${outputDoc}" -t "''${outputMan}" $(find "$bin"/bin -type f)
```
