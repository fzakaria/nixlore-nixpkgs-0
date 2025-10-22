From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 23.5 -> 25.0
Date: Wed, 22 Oct 2025 09:35:57 +0000
Message-ID: <454283.c3431374274@nixpkgs.nixlore.dev>
In-Reply-To: <454283@nixpkgs.nixlore.dev>
References: <454283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454283#issuecomment-3431374274
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not building for me:
``` sh
nixpkgs-review pr 454283

================================================================================
PR #454283: hwinfo: 23.5 -> 25.0
================================================================================
Author: bobvanderlinden
Branch: bobvanderlinden:hwinfo-25.0 -> NixOS:master
State: open

Description:
----------------------------------------
This upgrades hwinfo from 23.5 to 25.0. This includes a change to Makefile which introduces INSTALL_PREFIX, which defaults to /usr. Instead of replacing /usr we can now use an empty INSTALL_PREFIX.

See the relevant changes: https://github.com/openSUSE/hwinfo/compare/23.5..25.0


<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/by-name/hw/hwinfo/package.nix
================================================================================

-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 2c83c70eb487366ab65611b8f48cde52af02fdd6:refs/nixpkgs-review/0
$ git worktree add /home/emperor/.cache/nixpkgs-review/pr-454283-1/nixpkgs 2c83c70eb487366ab65611b8f48cde52af02fdd6
Preparing worktree (detached HEAD 2c83c70eb487)
Updating files: 100% (49440/49440), done.
HEAD is now at 2c83c70eb487 Merge 7a2e916f0376e343a8795532f3a2824e9ce11f45 into b5d4fb5c91626f5b92493f24397dda548b819717

$ nix build --file /nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/emperor/.cache/nixpkgs-review/pr-454283-1/nixpkgs nixpkgs-overlays=/tmp/tmpbl0fult0' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/emperor/.cache/nixpkgs-review/pr-454283-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp01stcijk.nix --argstr attrs-path /home/emperor/.cache/nixpkgs-review/pr-454283-1/attrs.nix
error: cycle detected in build of '/nix/store/5jqd2sf0jrz6xaybqjgd5a3bg5zj70n0-hwinfo-25.0.drv' in the references of output 'lib' from output 'out'

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/454283
--------- Report for 'x86_64-linux' ---------
6 packages failed to build:
hw-probe hwinfo hwinfo.bin hwinfo.dev hwinfo.lib nixos-facter

Logs can be found under:
/home/emperor/.cache/nixpkgs-review/pr-454283-1/logs

error: build log of '/nix/store/d901fb5mk559650z4ppjwqqpyiav5cp5-hw-probe-1.6.6.drv^*' is not available
error: build log of '/nix/store/dclz85apph1r4s7rrxn7kbsg8nvkcybc-nixos-facter-0.4.1.drv^*' is not available
error: build log of '/nix/store/jvp246jadrvq79hm7l99a562gzj1y6id-hw-probe-1.6.6' is not available
error: build log of '/nix/store/58cwh39rbb4l0b7f5hcr28z109iic4wc-nixos-facter-0.4.1' is not available

$ /nix/store/2hi6rw5m36as8drc4s47snk7bz3mlbgf-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/emperor/.cache/nixpkgs-review/pr-454283-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp01stcijk.nix --argstr attrs-path /home/emperor/.cache/nixpkgs-review/pr-454283-1/attrs.nix --nix-path 'nixpkgs=/home/emperor/.cache/nixpkgs-review/pr-454283-1/nixpkgs nixpkgs-overlays=/tmp/tmpbl0fult0' /nix/store/dhi1p814nmkwy76d98vfkak3c00mxk21-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
