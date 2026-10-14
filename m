From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 13:47:52 +0000
Message-ID: <573943.c6169878078@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-6169878078
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed the difference is that you're making D-Bus session services in the NixOS config also be found via `XDG_DATA_DIRS`. What benefits does this have? The reason I can think of is to keep consistency with home-manager?

1. It's simpler: for session services, instead of generating a config entry per package and deduplicating those, we link the needed files into the system profile, where `buildEnv` merges identical paths.
2. It's more consistent: session services are found through the search path for both the system profile and user profiles, where before the system profile was explicitly listed in the config (which caused duplicates, since the system profile is also on the search path) and user profiles relied on the search path. The system bus still only reads registered packages, since it does not trust user profiles.
3. Packages with only session services no longer need to be in `services.dbus.packages` when they're installed in a profile. That's like 70% of packages that ship dbus files, as measured by nix-index. So modules also need fewer entries (see the last commit, which removes a bunch of them), and users only need to update their config for the less common packages with system services or policies.
4. It keeps user profiles working. Removing `/share/dbus-1` from `pathsToLink` also removed it from the per-user profiles, which broke session services of `users.users.<name>.packages` and HM packages.
5. It doesn't need to strip files from `system.path` to work around desktops that link all of `/share` (#47173).
