From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: various mount-related fixes
Date: Mon, 15 Sep 2025 22:48:05 +0000
Message-ID: <443001.rc2350276749@nixpkgs.nixlore.dev>
In-Reply-To: <443001.rc2350220918@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev> <443001.rc2350220918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001#discussion_r2350276749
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

I implemented it like that originally, then did a small refactor to just pass around the proxy, as this felt nicer since the proxy can be used to do any dbus-related things on that unit later on. I'm cool with either though.
