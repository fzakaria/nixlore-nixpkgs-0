From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Mon, 01 Dec 2025 19:11:28 +0000
Message-ID: <466666.rc2578302901@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577384492@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577384492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2578302901
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -441,7 +446,10 @@ in
>      systemd.services.incus-startup = lib.mkIf cfg.softDaemonRestart {
>        description = "Incus Instances Startup/Shutdown";
>  
> -      inherit environment;
> +      inherit
> +        environment
> +        path

The original `inherit environment;` call would include `environment.PATH`, so this is minimal change unless I'm misunderstanding.
