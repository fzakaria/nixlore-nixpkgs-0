From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Fri, 30 Oct 2026 09:50:42 +0000
Message-ID: <535735.c6519858949@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-6519858949
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and will be ignored by suid executables, and as such isn't really viable to be the default.
> 
> That _is_ the correct behavior IMO. AT_SECURE should reduce the scope of features as much as possible. Also surely setuid binaries (any that you'd want to run on systems you care about) won't have a lot of DT_NEEDED entries anyway. Each dependency is another liability in that context since even static initialisers would have elevated capabilities. That's also what the guix patch did IIRC although that was because the per-package cache was resolved relative to the binary and not embedded in the ELF itself.

You can filter out suid executables with the ELF approach as well using `!__libc_enable_secure`, there are other tradeoffs when you consider where to store the cache.
