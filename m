From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: various mount-related fixes
Date: Fri, 19 Sep 2025 00:34:50 +0000
Message-ID: <443001.rc2361435025@nixpkgs.nixlore.dev>
In-Reply-To: <443001.rc2350220918@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev> <443001.rc2350220918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001#discussion_r2361435025
X-GitHub-Login: ElvishJerricco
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

As long as there's no resource penalty then sure. I'm not familiar enough with dbus to know if having a whack ton of objects laying around can be problematic.
