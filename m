From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Sat, 05 Sep 2026 12:49:49 +0000
Message-ID: <537190.rc3940675435@nixpkgs.nixlore.dev>
In-Reply-To: <537190.rc3916887599@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev> <537190.rc3916887599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#discussion_r3940675435
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -278,16 +298,36 @@ stdenv.mkDerivation {
> [...]
> +          exit 1
> +        fi
> +        mkdir -p "$out/etc/nginx"
> +        : > "$out/etc/nginx/dynamic-modules.conf"
> +        for so in "''${sofiles[@]}"; do
> +          for src in ${lib.escapeShellArgs (map (m: m.src) dynamicModules)}; do
> +            remove-references-to -t "$src" "$so"
> +          done

It is not needed anymore, but it was at the time of making the PR, this has since changed when Hexa refactored stuff around. Previously  we had `--add-dynamic-module=${mod.src}`, but now we have the `--add-dynamic-module=$dst` bit, where we copy it over first to `$NIX_BUILD_TOP`, and I missed that behavior change when rebasing, because I saw that `noSourceRefs` was kept (should probably be removed now).
