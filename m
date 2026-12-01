From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: add igvm support
Date: Tue, 01 Dec 2026 06:48:11 +0000
Message-ID: <590758.rc4750303581@nixpkgs.nixlore.dev>
In-Reply-To: <590758.patch.269f540d72b6@nixpkgs.nixlore.dev>
References: <590758@nixpkgs.nixlore.dev> <590758.patch.269f540d72b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590758#discussion_r4750303581
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libigvm/package.nix b/pkgs/by-name/li/libigvm/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    make -C igvm_c PREFIX="$out" PROFILE="$cargoBuildType" EXTRA_PARAMS="--profile $cargoBuildType" CFLAGS= install
> +    runHook postInstall
> +  '';
> +  checkPhase = ''
> +    runHook preCheck
> +    make -C igvm_c PREFIX="$out" PROFILE="$cargoBuildType" EXTRA_PARAMS="--profile $cargoBuildType" CFLAGS= test
> +    runHook postCheck
> +  '';

At this point we should use stdenv instead of the rust builder.
