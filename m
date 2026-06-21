From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: add Prometheus exporter support
Date: Sun, 21 Jun 2026 15:05:48 +0000
Message-ID: <532714.rc3448618512@nixpkgs.nixlore.dev>
In-Reply-To: <532714.rc3439560023@nixpkgs.nixlore.dev>
References: <532714@nixpkgs.nixlore.dev> <532714.rc3439560023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532714#discussion_r3448618512
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -46,6 +48,7 @@
>    enablePrinting ? false,
>    cups,
>    enableProfiling ? true,
> +  enablePrometheusExporter ? true,

> This PR does not enable metrics collection by default: no exporter service, listener, firewall rule, scraping, or persistence is active unless `services.samba.prometheusExporter.enable = true`.

I never doubted that.

> So the default impact is only the extra upstream binary/manpage plus libevent; the main Samba service behavior is unchanged.

This, however, is incorrect. A feature flag changes what code gets compiled. This may be as little as an additional entry in a switch statement or as drastic as swapping out an entire function body. Each line that is now included, even if the config disables the feature, can be a vulnerability. The easily observable behavior may stay the same but the actual behavior has changed.

To be clear, I am not accusing Samba of having a vulnerable parser or logic errors in their switch statements but rather making a point of reducing attack surface as a matter of principle, especially in the default package. There's `samba4Full` as a shortcut for more features and overrides for a more bespoke compile.

> this is mostly a packaging policy call

On this we are in full agreement. Thanks for engaging in this conversation 👍 

> If maintainers prefer the default samba4 package to stay smaller, I can also make enablePrometheusExporter default to false and have the NixOS option require or select an exporter-enabled package.
