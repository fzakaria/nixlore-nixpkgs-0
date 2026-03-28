From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dovecot_2_4: 2.4.2 -> 2.4.3
Date: Sat, 28 Mar 2026 02:27:50 +0000
Message-ID: <504136.c4146417905@nixpkgs.nixlore.dev>
In-Reply-To: <504136@nixpkgs.nixlore.dev>
References: <504136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504136#issuecomment-4146417905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now dovecot_pigeonhole_2_4 fails with:
> 
> > make[4]: Entering directory '/build/source/src/plugins/settings'
> > make[4]: *** No rule to make target '/nix/store/y3rg8yrlwwlnmcsr6rz9nfnjrf90cbs9-dovecot-pigeonhole-2.4.3/libexec/dovecot/settings-history.py', needed by 'settings-history-pigeonhole.h'.  Stop.

`dovecot_pkglibexecdir` should be set to the correct by the `dovecot-config` executable. No idea why it points to dovecot_pigeonhole's libexec instead.
See https://github.com/dovecot/pigeonhole/blob/2.4.3/src/plugins/settings/Makefile.am#L36.
