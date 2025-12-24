From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: Use `start-hyprland` for starting hyprland
Date: Wed, 24 Dec 2025 09:42:09 +0000
Message-ID: <471800.c3689266360@nixpkgs.nixlore.dev>
In-Reply-To: <471800@nixpkgs.nixlore.dev>
References: <471800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471800#issuecomment-3689266360
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this now happens (through `gdm-wayland-session` and others), but causes a problem with an up-to-date `unstable`. I'm not fully clear on the whole mechanism, but my Hyprland session fails to start with this in the log:
> 
> ```
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]: [ ERROR ] Unknown option '--watchdog-fd' !
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]: usage: Hyprland [arg [...]].
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]: Arguments:
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --help              -h       - Show this message again
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --config FILE       -c FILE  - Specify config file to use
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --socket NAME                - Sets the Wayland socket name (for Wayland s>
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --wayland-fd FD              - Sets the Wayland socket fd (for Wayland soc>
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --systeminfo                 - Prints system infos
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --i-am-really-stupid         - Omits root user privileges check (why would>
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --verify-config              - Do not run Hyprland, only print if the conf>
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2796]:     --version           -v       - Print this binary's version
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2795]: DEBUG from start-hyprland ]: hyprland exit, breaking poll, checking state
> Dec 21 09:36:40 dash /nix/store/w7fl1l8dzxmf4d8725k4vcb1inzl6c2k-gdm-49.2/libexec/gdm-wayland-session[2795]: DEBUG from start-hyprland ]: Hyprland exit cleanly.
> ```
> 
> As far as I was able to determine, only `start-hyprland` would add this flag. I'm not familiar enough with the relevant flakes to understand exactly how gdm starts the session. Is it possible we're getting these binaries from different sources? (e.g. `start-hyprland` from a newer branch through some other package?)
> 
> The flag which breaks was added in [016eb7a](https://github.com/hyprwm/Hyprland/commit/016eb7a23db54cb33ed722f682c7171027a91945), but the version of Hyprland currently in [nixpkgs](https://github.com/NixOS/nixpkgs/blob/b05ca0c28563c8c50ccfe02242e91202021bf6b3/pkgs/by-name/hy/hyprland/info.json) is `v0.52.2-b` from 2025-12-03, which it seems does not yet include this patch.
> 
> I've seen the same with lightdm, too, so I don't think `gdm-wayland-session` is to blame.

I am experiencing the same so I am forced to start Hyprland from the tty for some time already.

`hyprland-start` is not in my path... 🤔
