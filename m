From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 10:44:10 +0000
Message-ID: <564824.rc4052939009@nixpkgs.nixlore.dev>
In-Reply-To: <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev> <564824.patch.08db0d94eca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#discussion_r4052939009
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
> @@ -83,7 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      darwin.libpcap
>    ];
>  
> +  env.MULLVAD_RESOURCE_DIR = relaysList.directory;

Does the daemon get built with the value of this variable during build time? I assumed we had to wrap it.
