From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bird: Add birdc run0(8) wrapper
Date: Sat, 25 Jul 2026 16:09:37 +0000
Message-ID: <545617.rc3650493747@nixpkgs.nixlore.dev>
In-Reply-To: <545617.rc3650338403@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev> <545617.rc3650338403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617#discussion_r3650493747
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -77,7 +98,7 @@ in
>  
>    ###### implementation
>    config = mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = (lib.optional cfg.installWrapper userWrapper) ++ [ cfg.package ];

I have updated this. Please checkout the current implementation which uses `mkMerge`.

> The bird packages contains multiple binaries. The wrapper handles only birdc. But not sure if the current implementation would always use the correct birdc then if both are present.

I think so, as we explicitly use `lib.getExe` in the wrapper.
