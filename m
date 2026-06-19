From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: add Prometheus exporter support
Date: Fri, 19 Jun 2026 19:42:18 +0000
Message-ID: <532714.rc3444312204@nixpkgs.nixlore.dev>
In-Reply-To: <532714.rc3439560023@nixpkgs.nixlore.dev>
References: <532714@nixpkgs.nixlore.dev> <532714.rc3439560023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532714#discussion_r3444312204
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

> The package-level cost is small: one upstream binary/manpage plus libevent. A dry-run comparison on x86_64-linux showed about +0.11 MiB download and +0.47 MiB unpacked.

The package cost is not just size. Every line of code compiled is a possible vulnerability to be found. If I was worried about disk space, I'd probably not run NixOS - my last `gc` freed `>85 GiB`... :D

> Also, metrics/observability feels like a first-class operational feature rather than a “full Samba” feature. Users of small Samba installs may still want /metrics; requiring samba4Full would pull in unrelated functionality like LDAP, printing, mDNS, AD DC, regedit, and CephFS just to expose metrics.

`samba4Full` is not a requirement, it is a shortcut. Nothing prevents you from installing Samba with the set of features you need. The overrides provide a very convenient way of enabling features. (Though out of curiosity, I do wonder if there is some way to link runtime configuration fields and the override.)

The prometheus exporter is behind a feature flag for good reason. It is not a core feature of Samba and also not needed for normal operation. You may find a prometheus instance in enthusiast homelabs and enterprises, maybe even some medium size businesses. You will not find that in any normal home just looking to have a reliable file server.

The default Samba package should - _**in my opinion**_ - target the smallest feature set necessary to expose the functionality people expect. That is the ability to share files. I'd probably even consider it fair to expect the ability to discover your share (`mDNS`) but even that is currently not part of the slim package.

To provide a different perspective: I am running a homelab. The primary cause for disk failure over the past few years have been logs and metrics. Nowadays I go out of my way to disable logs and metrics collection (or at least persistence thereof) unless I have the clear intention of inspecting them later on. On the other hand, I am running an IDM instance and would like to manage my users there and not on the Samba host, yet this feature (LDAP) is disabled by default. As mentioned before, the same goes for `mDNS`.

> Users of small Samba installs may still want /metrics; requiring samba4Full would pull in unrelated functionality like LDAP, printing, mDNS, AD DC, regedit, and CephFS just to expose metrics.

This is essentially making the point that every nix user should welcome the bloat of a feature they won't use (`prometheus exporter`) so you don't have to install features you don't use.

---

Just to reiterate, this is **MY OPINION**. I am not an authority in this repository.

Best,
Gab

---

Edit - Just to avoid a misunderstanding:

> > Users of small Samba installs may still want /metrics; requiring samba4Full would pull in unrelated functionality like LDAP, printing, mDNS, AD DC, regedit, and CephFS just to expose metrics.
>
> This is essentially making the point that every nix user should welcome the bloat of a feature they won't use (`prometheus exporter`) so you don't have to install features you don't use.

Bloat may be a strong word. This is a matter of perspective. I just wouldn't think it reasonable for me to ask anyone else to welcome `mDNS` or `LDAP` just because they seem like basic features to me.
