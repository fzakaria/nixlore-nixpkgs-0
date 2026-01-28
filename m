From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Wed, 28 Jan 2026 17:39:46 +0000
Message-ID: <463361.rc2737773586@nixpkgs.nixlore.dev>
In-Reply-To: <463361.rc2736522896@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev> <463361.rc2736522896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#discussion_r2737773586
X-GitHub-Login: RossComputerGuy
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

Huh, I'll have to take a look at what I did. It might've been an infinite recursion thing. I'm traveling right now so I won't be able to look at it for some time.
