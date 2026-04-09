From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Thu, 09 Apr 2026 11:05:43 +0000
Message-ID: <466312.rc3057320444@nixpkgs.nixlore.dev>
In-Reply-To: <466312.rc3057259770@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.rc3057259770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r3057320444
X-GitHub-Login: undefined-landmark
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

I first set it up with `/var/lib/autobrr` but this created the following message: `(autobrr)[925]: autobrr.service: Found pre-existing public StateDirectory= directory /var/lib/autobrr, migrating to /var/lib/private/autobrr`. This caused me to change it.

There are some references to `/var/lib/private` in nixpkgs but not with tmpfiles. As tmpfiles doesn't complain, and autobrr loads the config in the test, I believe this is fine.
