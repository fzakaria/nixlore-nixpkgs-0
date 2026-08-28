From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Fri, 28 Aug 2026 05:06:19 +0000
Message-ID: <548066.rc3878054032@nixpkgs.nixlore.dev>
In-Reply-To: <548066.rc3876794369@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.rc3876794369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r3878054032
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +256,24 @@ in
>        ]
>        ++ lib.optional (cfg.openFirewall && cfg.settings.tcp-control.enabled) cfg.settings.tcp-control.port
>        ++ lib.optional (cfg.openFirewall && cfg.settings.http.enabled) cfg.settings.http.port;
> +
> +    users.groups.avahi-snapserver = { };
> +
> +    # Add D-Bus policy for avahi

The policy is based on [this](https://github.com/avahi/avahi/blob/master/avahi-daemon/avahi-dbus.conf.in) example from avahi
