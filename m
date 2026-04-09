From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Thu, 09 Apr 2026 10:53:34 +0000
Message-ID: <466312.rc3057259770@nixpkgs.nixlore.dev>
In-Reply-To: <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r3057259770
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -79,23 +78,35 @@ in
> [...]
> -      ];
> -      wants = [ "network-online.target" ];
> -      wantedBy = [ "multi-user.target" ];
> +    systemd = {
> +      tmpfiles.settings = {
> +        "10-autobrr" = {
> +          # DynamicUser uses /var/lib/private/
> +          "/var/lib/private/autobrr/config.toml"."L+" = {

I wonder if this is done a lot in other modules (linking to the `/var/lib/private` path due to `DynamicUser`). This is one of the scenarios where using a `PreStart` script could make sense.

A quick `git grep` suggests that it is not widely done. However if it works (the NixOS test suggests that it _does_) then I'm fine with it.
