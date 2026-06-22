From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 19:24:11 +0000
Message-ID: <533995.rc3454888066@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454060621@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454060621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454888066
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

My thinking was:

1. `services.qui.settings.sessionSecretFile` is always going to be accessible to users now, since `services.qui.settings` is free-form.
2. I wanted to avoid potential conflicts between `services.qui.secretFile` and `services.qui.settings.sessionSecretFile`.
3. Even working around conflicts, I still think having only one knob to configure a setting is good practice.
4. The new location is what I would expect users to reach for when referencing upstream docs.

I think what I meant in that comment was that we could defensibly keep the `services.qui.settings.sessionSecretFile`-only version the way I have it, as well as completely strip the `LoadCredential` logic. So the option would become a "raw path" that the user handles however they like. I'm not sure if that would be good practice or not though, and it would most likely be breaking for some users.

I suppose one argument in favor of maintaining two knobs is that we could expose `services.qui.settings.sessionSecretFile` as the "raw path" option, and `services.qui.secretFile` could be reserved as the "nixos managed" option via proper `LoadCredential` hardening. I still don't personally love it, but I'm happy to make the change if you do prefer it.
