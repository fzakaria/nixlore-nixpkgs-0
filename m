From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:14:22 +0000
Message-ID: <560431.rc4294531320@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294531320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -7,13 +7,30 @@
> [...]
> +    ];
> +    udp = [
> +      5353 # mDNS
> +      (cfg.settings.stream.video.port or 47998)
> +      (cfg.settings.stream.control.port or 47999)
> +      (cfg.settings.stream.audio.port or 48000)
> +    ];
> +  };

We are only using this in one place to my quick eye, so it can stay like it was before.
