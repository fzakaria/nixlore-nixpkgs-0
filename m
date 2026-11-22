From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix riscv64-linux & loongarch64 build
Date: Sun, 22 Nov 2026 13:11:20 +0000
Message-ID: <573960.rc4658238268@nixpkgs.nixlore.dev>
In-Reply-To: <573960.patch.6d9a1dc4e21d@nixpkgs.nixlore.dev>
References: <573960@nixpkgs.nixlore.dev> <573960.patch.6d9a1dc4e21d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573960#discussion_r4658238268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
> @@ -87,6 +133,17 @@ let
> [...]
> +        ''
> +          cp ${rolldown-binding}/lib/rolldown-binding.node \
> +            node_modules/.pnpm/rolldown@${rolldown-binding.version}/node_modules/rolldown/dist/shared/rolldown-binding.${bindingSuffix}.node
> +          cp ${lightningcss-node}/lib/lightningcss.node \
> +            node_modules/.pnpm/lightningcss@${lightningcss.version}/node_modules/lightningcss/lightningcss.${bindingSuffix}.node
> +        ''
> +      else
> +        null;

The next person that wants to update prometheus will have a really hard time, as the build is significantly different on those platforms then on x86_64-linux and I think there is pretty high chance that it will just break for those exotic platforms.

I think the only maintainable way it to always rebuild those bindings, preferable in less nix code.
