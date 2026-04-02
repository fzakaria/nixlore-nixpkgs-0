From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 05:26:03 +0000
Message-ID: <502388.rc3025970752@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3025413429@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3025413429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025970752
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +          name = "net.ipv6.conf.${iface}.accept_ra_rt_info_max_plen";
> +          value = 64;
> +        }
> +      ]) cfg.backboneInterfaces
> +    );
> +
> +    # OTBR uses avahi for mDNS service publishing
> +    services.avahi = {

The deprecation landed on upstream `main` in Feb 2026, after the `thread-reference-20250612` tag we're packaging. This tag's `CMakeLists.txt` still defaults `OTBR_MDNS` to `"avahi"`, and `src/mdns/CMakeLists.txt` only supports `"avahi"` or `"mDNSResponder"` (no `"openthread"` option at this release). So avahi is correct for now. I added a TODO comment in package.nix to revisit when we bump versions.
