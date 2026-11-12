From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{26,27}: clean up preInstall phase
Date: Thu, 12 Nov 2026 19:15:21 +0000
Message-ID: <567671.rc4555158080@nixpkgs.nixlore.dev>
In-Reply-To: <567671.rc4553172194@nixpkgs.nixlore.dev>
References: <567671@nixpkgs.nixlore.dev> <567671.rc4553172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567671#discussion_r4555158080
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -135,36 +135,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # Specifically exclude GOARM; it doesn't appear in the folder output names
> +      isCrossGo = GOHOSTOS != GOOS || GOHOSTARCH != GOARCH;
> +    in
> +    # When we're cross-compiling to another OS or architecture, Go puts our architecture's binaries as bin/go{,fmt},
> +    # and their binaries as bin/$goos_$goarch/go{,fmt}. We only want the host binaries, so when build/host GOOS/GOARCH differ,
> +    # move the host binaries over the build binaries. Also remove other stuff just for the build platform.
> +    lib.optionalString isCrossGo ''
> +      mv bin/*_*/* bin

I'll leave it for the time being. A future PR will fix-up cross-compiling the toolchain to Windows, and will need some tweaks there, so I might do it then.
