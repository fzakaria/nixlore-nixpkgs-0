From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: various mount-related fixes
Date: Mon, 15 Sep 2025 22:54:52 +0000
Message-ID: <443001.rc2350283871@nixpkgs.nixlore.dev>
In-Reply-To: <443001.rc2350221398@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev> <443001.rc2350221398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001#discussion_r2350283871
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1189,6 +1199,17 @@ won't take effect until you reboot the system.
> [...]
>  
>      for (unit, unit_state) in &current_active_units {
> +        // Don't touch units not explicitly written by NixOS (e.g. units created by generators in
> +        // /run/systemd/generator*)
> +        if !unit_state
> +            .proxy
> +            .get("org.freedesktop.systemd1.Unit", "FragmentPath")
> +            .map(|fragment_path: String| fragment_path.starts_with("/etc/systemd/system"))

I would rather be on the side of explicitly including the information we are predicating whether the unit is managed by nixos, rather than choosing which information means the unit is _not_ managed by nixos. For example, there's also a `UnitFileState=transient` that we probably don't want to touch either. Speaking of which, I don't even see `generated` documented [here](https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.systemd1.html), but it definitely shows up in `systemctl show -P UnitFileState` output :/.

One argument in favor of explicitly looking at whether the unit exists in `/etc/systemd/system` is that existing logic in stc-ng only looks in that location in order to do diffing of units across NixOS generations (hence [this](https://github.com/NixOS/nixpkgs/issues/389928) bug). I would love to get away from doing all that logic altogether and just use `NeedDaemonReload`, but we wouldn't be able to support custom unit properties like `X-Reload-Triggers` if we didn't do the manual unit inspection.
