From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu, terraform: refactor, use finalAttrs pattern
Date: Tue, 03 Nov 2026 13:25:48 +0000
Message-ID: <582657.rc4455274784@nixpkgs.nixlore.dev>
In-Reply-To: <582657.patch.dbabdfd988ef@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev> <582657.patch.dbabdfd988ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657#discussion_r4455274784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -5,197 +5,153 @@
> [...]
> +
> +              # Create a wrapper for opentofu to point it to the plugins dir.
> +              mkdir -p $out/bin/
> +              makeWrapper "${lib.getExe finalAttrs.finalPackage}" "$out/bin/${finalAttrs.finalPackage.meta.mainProgram}" \
> +                --set NIX_TERRAFORM_PLUGIN_DIR $out/libexec/terraform-providers \
> +                --prefix PATH : "${lib.makeBinPath wrapperInputs}"
> +            '';
> +          }

You could add a combining `passthru.withPlugins` here to keep support for chaining.
Something like ` withPlugins = newPlugins: withPlugins (x: newPlugins x ++ actualPlugins);`
