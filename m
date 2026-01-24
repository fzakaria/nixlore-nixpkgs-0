From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Sat, 24 Jan 2026 18:46:08 +0000
Message-ID: <473649.rc2724486371@nixpkgs.nixlore.dev>
In-Reply-To: <473649.patch.cdfc90c4e5b5@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev> <473649.patch.cdfc90c4e5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#discussion_r2724486371
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -346,6 +346,56 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.services.lasuite-docs-postgresql-setup = mkIf cfg.postgresql.createLocally {

A mandatory SQL function shouldn't be gated behind `postgresql.createLocally`
