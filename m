From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 17:47:18 +0000
Message-ID: <532447.rc3553668299@nixpkgs.nixlore.dev>
In-Reply-To: <532447.rc3552778479@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.rc3552778479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3553668299
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
> @@ -83,6 +88,84 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # On Linux, kiro-cli-chat embeds a generic-Linux-glibc bun (101 MiB) and a
> +  # tui.js bundle. On first --tui run it self-extracts those to
> +  # ~/.local/share/kiro-cli/ and exec()s the extracted bun, which fails on
> +  # NixOS because the dynamic loader path /lib64/ld-linux-x86-64.so.2 doesn't

I think we'd have to do that on the embedded bun. I'll investigate FHS. If that is the preferred way to do this, then we should go that route.
