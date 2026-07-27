From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 27 Jul 2026 19:27:01 +0000
Message-ID: <543446.c5095819552@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5095819552
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless the relevant configuration all happens via environment variables in which case a better solution would be to add them to auto-loaded nushellconfig

Yeah, I linked to the docs that describe how to do that. We should tell people to do that if they insist on using it as a login shell, with NixOS-specific advice. That's my entire point. Adding a warning about this seems like the perfect solution to me.

---

That said, I protest calling it a "better" solution. By which metric? A POSIX condom will outperform rawdogging nushell in session correctness, maintenance overhead *and* even login speed (nushell does a bunch of slow text parsing to give nicely typed access to `$env` that POSIX skips, which is much higher overhead than an additional `exec`).

To be clear, you're not in control of any of the POSIX init code I'm concerned about. It's files like `/run/current-system/etc/bashrc` and other POSIX rcfiles that can contain all kinds of configuration, as set up by random NixOS modules by authors who might not even be aware nushell exists.

nushell doesn't execute or evaluate them, because it's not POSIX-compatible, and hence it's unpredictable what may be broken on any given user's system if they don't use a POSIX init shell, especially if you count going forward.

In the long term, projects like `environment.d` might solve this issue, but at the moment too much still relies on POSIX scripts being executed in *just* the right order.
