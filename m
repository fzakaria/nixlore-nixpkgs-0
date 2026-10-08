From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-build-sbf: init at 4.4.0
Date: Thu, 08 Oct 2026 10:08:24 +0000
Message-ID: <570340.rc4217616077@nixpkgs.nixlore.dev>
In-Reply-To: <570340.patch.8ebef4f105c4@nixpkgs.nixlore.dev>
References: <570340@nixpkgs.nixlore.dev> <570340.patch.8ebef4f105c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570340#discussion_r4217616077
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-build-sbf/package-versions.nix b/pkgs/by-name/ca/cargo-build-sbf/package-versions.nix
> @@ -0,0 +1,123 @@
> [...]
> +          wrapProgram $out/bin/$bin \
> +            --prefix PATH : "${lib.makeBinPath [ coreutils ]}:${platformTools}/rust/bin" \
> +            --set RUSTC "${platformTools}/rust/bin/rustc" \
> +            --run 'args=("$@")
> +            if [ "''${args[0]-}" = build-sbf ]; then args=("''${args[@]:1}"); fi
> +            if [ "''${args[0]-}" = test-sbf ]; then args=("''${args[@]:1}"); fi
> +            extra=()
> +            case " ''${args[*]-} " in *" --skip-tools-install "*) ;; *) extra+=(--skip-tools-install);; esac

This joins all the arguments into a string, could we not use @ to iterate over the arguments ?
