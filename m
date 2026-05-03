From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vsftpd: cannot log in with `localUsers` configured
Date: Sun, 03 May 2026 20:12:53 +0000
Message-ID: <515531.c4367069565@nixpkgs.nixlore.dev>
In-Reply-To: <515531@nixpkgs.nixlore.dev>
References: <515531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515531#issuecomment-4367069565
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir This might be how `services.vsftpd` was intended to work, but I disagree that this change of behaviour isn't new and isn't a functional regression.

I had intended to use vsftpd with local system user accounts. It isn't obvious to me, either from the [NixOS option documentation](https://search.nixos.org/options?channel=25.11&query=services.vsftpd&show=option:services.vsftpd.localUsers) or the [vsftpd.conf documentation](https://linux.die.net/man/5/vsftpd.conf) that this should require `cfg.enableVirtualUsers` and `cfg.userDbPath` to both be set.  I don't think my use case is particularly unusual.

Further, I've tested as far back as NixOS 22.11, and my configuration worked as expected there, so this change of behaviour very much _is_ new. I only stopped at 22.11 because 22.05 had some unrelated evaluation errors I didn't want to spend too much time debugging, not because the vsftpd module worked as it was apparently designed there.

I think we need to do one of:

- Adapt the vsftpd module such that `localUsers = true` works without needing to also set `enableVirtualUsers` and `userDbPath`.
- Document this in the 26.05 release notes as a backwards-incompatible change, and ideally also add module evaluation warnings or errors to catch people using `localUsers` without `enableVirtualUsers`.
- Back #420889 out of 26.05 and re-attempt the fixes in that PR in 26.11 when we can take a bit more time to make sure we're not introducing regressions.
