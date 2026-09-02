From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Wed, 02 Sep 2026 17:33:25 +0000
Message-ID: <537190.rc3916887599@nixpkgs.nixlore.dev>
In-Reply-To: <537190.patch.27719f242554@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev> <537190.patch.27719f242554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#discussion_r3916887599
X-GitHub-Login: Ma27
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

Why is this needed in the first place?

The nginx with the dynamic echo module builds fine without this and having references to $src somewhere in there sounds like we're holding something else very wrong.
