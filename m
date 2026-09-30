From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Wed, 30 Sep 2026 05:53:54 +0000
Message-ID: <559244.c5905032747@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5905032747
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am not convinced we actually test enough to be confident that 0003-add-rootprefix-to-lookup-dir-paths.patch can be dropped. There's a lot of stuff in PREFIX "/lib/" and I'm very uncomfortable removing this patch on the basis that the existing tests pass. Someone needs to actually look through there to make sure there's nothing to break that we simply aren't testing yet.
>
> I would like to see at least some pointers where to look for things that you assume might break. Otherwise this is an impossible bar to clear. I'm happy to run the version without this patch on my own machine. That plus our standard test suite should give us enough confidence to drop it.

Searching systemd for usages of these macros that do have corresponding `PREFIX "/lib/"` output files:
```
$ rg -IN -o --pcre2 '(?<=CONF_PATHS(|_STRV|_NULSTR)\(")[^"]+(?="\))' \
  | rg -v '^systemd$' | sort -u \
  | while read p; do \
    test -e /run/current-system/systemd/lib/"$p" && echo "$p"; \
  done
environment.d
nvpcr
systemd/initrd-preset
systemd/network
systemd/ntp-units.d
systemd/oci-registry
systemd/portable/profile
systemd/repart/definitions
systemd/system-preset
systemd/user-preset
udev/rules.d
```
We just need to check and see if any of these files are load bearing for any obvious use case and haven't already been handled by a NixOS module putting it in `/etc` or something. I think that should be a relatively straightforward analysis, and we shouldn't remove that patch until that's been done.
