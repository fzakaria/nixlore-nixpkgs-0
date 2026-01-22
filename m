From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 21:11:11 +0000
Message-ID: <482512.rc2718645181@nixpkgs.nixlore.dev>
In-Reply-To: <482512.rc2715134208@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.rc2715134208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718645181
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> 
> -    users.users.traefik = {
> -      group = "traefik";
> -      home = cfg.dataDir;
> -      createHome = true;
> -      isSystemUser = true;
> -    };
> +    systemd.tmpfiles.settings."10-traefik" = mkMerge [

Restored dynamic.settings. I was talking about adding path support to files too, but this is feature creep at this point and I just want to get your work into master as quickly as possible.
