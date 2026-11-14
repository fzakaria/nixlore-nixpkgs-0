From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Sat, 14 Nov 2026 23:35:36 +0000
Message-ID: <548066.rc4576216213@nixpkgs.nixlore.dev>
In-Reply-To: <548066.rc4566204615@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.rc4566204615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r4576216213
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +256,25 @@ in
> [...]
> +          <policy group="avahi-snapserver">
> +              <allow send_destination="org.freedesktop.Avahi"/>
> +              <allow receive_sender="org.freedesktop.Avahi"/>
> +          </policy>
> +        </busconfig>
> +      '')
> +    ];
>    };

That definitely makes sense, they are now only added when `config.services.avahi.enable` is true
