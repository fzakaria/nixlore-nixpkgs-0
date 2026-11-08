From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_2.4.0_=E2=86=92_3.1.0?=
Date: Sun, 08 Nov 2026 14:36:55 +0000
Message-ID: <584961.rc4506580265@nixpkgs.nixlore.dev>
In-Reply-To: <584961.patch.13272b859f8a@nixpkgs.nixlore.dev>
References: <584961@nixpkgs.nixlore.dev> <584961.patch.13272b859f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584961#discussion_r4506580265
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -18,81 +18,99 @@
> [...]
>    testers,
>    nixtamal,
> +  withTUI ? ocamlPackages ? console && stdenv.hostPlatform.parsed.cpu.bits >= 64,
>  }:
>  
> -ocamlPackages.buildDunePackage (finalAttrs: {
> +let
> +  ocPkgs = ocamlPackages.overrideScope (

@vbgl Is this a reasonable way to handle this? I want to turn off unused `jsont` features project-wide. This will cascade so I only need to define the override once, but it still feels a little odd.
