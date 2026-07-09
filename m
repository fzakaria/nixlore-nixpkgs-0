From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 15:20:54 +0000
Message-ID: <532447.rc3552778479@nixpkgs.nixlore.dev>
In-Reply-To: <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3552778479
X-GitHub-Login: dtomvan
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

> because the dynamic loader path /lib64/ld-linux-x86-64.so.2 doesn't exist

I think if that's the only issue you can ship the original binaries except for `patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)"`? Or would you have to do this inside of the embedded bun?

Either way, I think this is all way too hacky to be justified by not having to use an FHS environment. I think these are exactly the kind of binaries that it is meant for.
