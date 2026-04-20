From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Mon, 20 Apr 2026 14:20:19 +0000
Message-ID: <499230.rc3111340597@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3105926756@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3105926756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3111340597
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.pdudaemon;
> +  configFile = pkgs.writeText "pdudaemon.conf" (
> +    lib.generators.toJSON { } {

@SuperSandro2000 and I discussed it on matrix, the drawback of my approach is updates introducing new fields, which requires me to add them upon updates.

He said it was my choice, I'd favor explicit over implicit fields, even though this might be a little more effort on my end in the long run.
