From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Wed, 28 Jan 2026 12:58:54 +0000
Message-ID: <463361.rc2736522896@nixpkgs.nixlore.dev>
In-Reply-To: <463361.patch.25908a8aa3a7@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev> <463361.patch.25908a8aa3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#discussion_r2736522896
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -566,7 +566,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>              # We wouldn't need to *copy* all, but it's easier and the result is temporary anyway.
>              installPhase = ''
>                mkdir -p "$out"/bin
> -              cp -a '${prevStage.bintools.bintools}'/bin/* "$out"/bin/
> +              cp -a '${prevStage.binutils.bintools}'/bin/* "$out"/bin/

Won't this do the wrong thing when we're using LLVM bintools?
