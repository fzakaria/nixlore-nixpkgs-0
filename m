From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Mon, 01 Dec 2025 14:47:09 +0000
Message-ID: <466666.rc2577388401@nixpkgs.nixlore.dev>
In-Reply-To: <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.patch.88feed68a57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2577388401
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

Was there a reason you added the path here? I don't think it's necessary and only the incus server itself should need the path. The server does all the work. Please remove if you don't have a specific reason you added here.
