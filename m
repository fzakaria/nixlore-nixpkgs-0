From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 17:24:31 +0000
Message-ID: <427017.r3381195884@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#pullrequestreview-3381195884
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. I’d like to land this for sure, as it’s a clear incremental improvement, even if I do hope we can obsolete it by 26.05!

In terms of how to handle the (hopefully) one‐off run, I think we should drop everything that was already a `throw` in 25.05, convert everything else that was in 25.05 to a `throw`, and add warnings to aliases added in 25.11. For better or worse we already in practice turn many things into `throw`s without warnings every release cycle, and there’s no concern about the overlapping support window if we restrict ourselves to making aliases present in 25.05 `throw`s. This will help avoid migrating many old aliases to `by-name`.

Unfortunately it’s kind of annoying to determine this cut‐off reliably, since our date‐based system is not actually tied to when a merge happened, let alone the release cycle. I did some research:

1. The latest addition date of a simple currently‐not‐throwing alias present in the 25.05 release tag is 2025‐05‐19.
2. The earliest addition date of a simple currently‐not‐throwing alias that is not the 25.05 release tag is… nominally 2021‐08‐16 because something went wrong with the PR adding `linuxPackages_6_13_hardened`, `linux_6_13_hardened`, `linuxPackages_6_14_hardened`, and `linux_6_14_hardened`, but actually 2025‐05‐13. All except `follow`, `lima-bin`, and `zint` were added in June or later. `zint` is the only one of those missing a `lib.warnOnInstantiate`.
3. The latest addition date of a currently‐throwing simple alias that was already a `throw` in the 25.05 release tag is `rke2_testing` from 2025‐06‐02; the latest before that was 2025-05-18.
4. The earliest addition date of a currently‐throwing simple alias that was not already a `throw` in the 25.05 release tag is 2024‐03‐24. The ones before 2025‐05‐19 are `afpfs-ng`, `ats`, `axmldec`, `buildXenPackage`, `clamsmtp`, `cloudlogoffline`, `dbench`, `ggobi`, `insync-emblem-icons`, `lesstif`, `libgadu`, `libmp3splt`, `libpseudo`, `libviper`, `mp3splt`, `nix-plugin-pijul`, `polipo`, `presage`, `rke2_1_29`, `setserial`, `siproxd`, `sloccount`, `subberthehut`, `suitesparse_4_2`, `suitesparse_4_4`, `syncthing-tray`, `tkgate`, `unicap`, `vwm`, `xmlroff`.

Therefore:

1. We can safely add warnings to every alias with a date of 2025‐05‐20 or later.
2. We should manually add `lib.warnOnInstantiate` to `zint`.
3. We can drop every `throw` with a date of 2025‐05‐18 or earlier, except for my list of exceptions.
4. We can convert every non‐throwing, non‐preserved alias with a date of 2025‐05‐19 or earlier into a `throw`, except for my list of exceptions.

So the script should be a big help here, in combination with a little extra work.

Note that my methodology is messy and ignores multi‐line aliases and stuff. It also doesn’t catch aliases to things that indirectly `throw`. We probably have to manually check everything that isn’t a simple one‐line alias for this, but there should be much fewer of those than what’s covered by this. I could have always made mistakes here.

I derived these with `let diff = a: b: removeAttrs a (builtins.attrNames b); aliases = ref: let nixpkgs = import (builtins.getFlake "nixpkgs/${ref}"); in diff (nixpkgs { }) (nixpkgs { config.allowAliases = false; }); in builtins.attrNames …` and a lot of gross `rg` pipelines.
