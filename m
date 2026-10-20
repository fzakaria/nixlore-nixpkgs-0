From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:15:17 +0000
Message-ID: <574069.rc4326675196@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326675196
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +    services.meilisearch = mkIf (cfg.enable && cfg.aux.meilisearch.enable) {
> +      enable = true;
> +      masterKeyFile = cfg.aux.meilisearch.masterKeyFile;
> +      settings = {
> +        experimental_dumpless_upgrade = true;
> +        # upgrade_db = true; # TODO for 26.11 and later
> +        no_analytics = true;
> +        env = "production";

Seems current meilisearch does not support `experimental_dumpless_upgrade`? In my test, meilisearch crashloops and takes api/admin/push down with it.

`upgrade_db`, by contrast, seems auto enabled in current nixpkgs. So is `no_analytics`, so just the `env` should stay.
