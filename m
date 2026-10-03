From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Sat, 03 Oct 2026 00:07:44 +0000
Message-ID: <468239.c5963434365@nixpkgs.nixlore.dev>
In-Reply-To: <468239@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239#issuecomment-5963434365
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trazfr thanks for applying it!

Before this gets merged, could you squash the two commits into one? The [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) ask for follow-up fixes to be squashed, and the first commit's message can stay as it is.

The `Co-authored-by:` line that GitHub added to the second commit has my private email address in it. When you squash, could you use my noreply address instead? Dropping the line is fine too.
```
Co-authored-by: ferris-qq <186204649+ferris-qq@users.noreply.github.com>
```
Optional, since you'll be amending anyway: with `mkDefault`, 127.0.0.1 is only a default (and with systemd-resolved it goes to resolved's `DNS=`, not /etc/resolv.conf), so the description could read:
```nix
      description = ''
        Whether to default {option}`networking.nameservers` to 127.0.0.1; a value set there takes precedence.
      '';
```
Disclosure: drafted with help from Claude Code (Claude Opus 5.5).
