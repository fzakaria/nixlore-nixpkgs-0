From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: various mount-related fixes
Date: Fri, 19 Sep 2025 01:39:31 +0000
Message-ID: <443001.rc2361493384@nixpkgs.nixlore.dev>
In-Reply-To: <443001.rc2350220918@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev> <443001.rc2350220918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001#discussion_r2361493384
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -219,29 +219,36 @@ fn get_active_units(
> [...]
> +
> +                if following.is_empty() && state != "inactive" {
> +                    Some((
> +                        id,
> +                        UnitState {
> +                            state,
> +                            substate,
> +                            proxy,

Ah right, makes sense. I don't think it should be an issue, it is populating a `Proxy` instance (https://docs.rs/dbus/latest/dbus/blocking/struct.LocalConnection.html#method.with_proxy) with the systemd unit's DBus path for more convenient future usage, so some minor memory consumption increase, but no network side-effects, if that was the concern.
