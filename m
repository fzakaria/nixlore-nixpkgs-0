From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 18:21:07 +0000
Message-ID: <547493.rc3692507442@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690424534@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690424534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3692507442
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/kjn --prefix PATH : ${lib.makeBinPath [ jujutsu ]}
> +  '';
> +
> +  meta = {
> +    description = "Track your code review progress hunk-by-hunk through history rewrites for jj users";
> +    homepage = "https://github.com/Yuki-bun/kenjutu";

> Where does finalAttrs come from, 

`finalAttrs` is the attribute set after having applied all [overrides](https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs).

> would `finalAttrs.version` also work?

`src.tag` and `version` are semantically different. If you use `finalAttrs.version` and someone overrides the `version` via `overrideAttrs`, the resulting URL will be invalid. 
If you use `finalAttrs.src.tag`, it will always be a valid URL. But in the `src` attrset, you should specify a `tag` instead of a `rev`.
