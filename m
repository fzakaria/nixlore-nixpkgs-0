From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose: 5.5.1 -> 5.6.0, disable compose-relay build
Date: Wed, 07 Oct 2026 07:18:35 +0000
Message-ID: <570501.rc4204134945@nixpkgs.nixlore.dev>
In-Reply-To: <570501.patch.63bf69e75722@nixpkgs.nixlore.dev>
References: <570501@nixpkgs.nixlore.dev> <570501.patch.63bf69e75722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570501#discussion_r4204134945
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
> @@ -32,6 +32,7 @@ buildGoModule (finalAttrs: {
>  
>    doCheck = false;
>    doInstallCheck = true;
> +  excludedPackages = [ "relay" ];

New module `compose-relay` introduced in this release. The code for is present in the same repo, but really it's just a Docker image. Compiling `compose-relay` is unnecessary for `docker-compose`, so I excluded the package.
More info in [the relay README](https://github.com/docker/compose/blob/524a36d2cf2deaf9eed1c3671d7cb93f07671b48/relay/README.md).
