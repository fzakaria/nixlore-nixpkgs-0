From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Mon, 15 Dec 2025 19:02:22 +0000
Message-ID: <469788.rc2620505447@nixpkgs.nixlore.dev>
In-Reply-To: <469788.rc2619962297@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.rc2619962297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2620505447
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -129,25 +130,19 @@ buildGoModule (finalAttrs: {
> [...]
> +          "rke2_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor rke2Version);
>        in
> -      {
> -        version = testers.testVersion {
> -          package = finalAttrs.finalPackage;
> -          version = "v${finalAttrs.version}";
> -        };
> -      }

I added `versionCheckHook` instead, can't we use that? I tested it and it seems to work fine (plus k3s already uses it anyway).
