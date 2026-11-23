From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{26,27}: add function to check if internally-linked PIE is supported for platform
Date: Mon, 23 Nov 2026 05:23:58 +0000
Message-ID: <583379.rc4662099732@nixpkgs.nixlore.dev>
In-Reply-To: <583379.rc4661860664@nixpkgs.nixlore.dev>
References: <583379@nixpkgs.nixlore.dev> <583379.rc4661860664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583379#discussion_r4662099732
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -178,6 +184,11 @@ lib.extendMkDerivation {
>            go = finalAttrs.finalPackage;
>            inherit buildGoModule;
>          };
> +
> +        # Tests whether this version of Go supports PIE when internally linking.
> +        # Internally linking is required when CGo is disabled, so this can be used to
> +        # determine if you should pass the flag enabling PIE.
> +        internalPIESupported = goAttrs: lib.elem goAttrs.GOARCH (internalPIESupport.${goAttrs.GOOS} or [ ]);

I was planning on using it in `buildGoModule` with `hostPlatform.go` to choose whether to use the flag. Doing it in Go itself based on `targetPlatform` could also work, but it feels a bit more indirect-y/hard to quickly understand IMO. (I do confess I'm a bit target traumatized after all the previous work :D)
