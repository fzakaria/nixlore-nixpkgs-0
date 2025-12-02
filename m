From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 20:53:47 +0000
Message-ID: <466666.rc2582746357@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577388401@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577388401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582746357
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -420,7 +422,10 @@ in
>      systemd.services.incus-user = {
>        description = "Incus Container and Virtual Machine Management User Daemon";
>  
> -      inherit environment;
> +      inherit
> +        environment
> +        path

Fair enough, but that was probably a mistake originally. If we remove it from these two services do the tests pass? If so, then we should not carry it along. Including this path brings a lot of dependencies into scope for these services, and increases the churn their (admittedly small) unit derivations will have. Either way, it should be simple to test that we don't need them.
