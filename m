From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 23:11:38 +0000
Message-ID: <500271.c4078565014@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4078565014
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we just direct users to `dovecot2.settings.sieve_pipe_bin_dir` and remove the `services.dovecot2.sieve.*` options for 2.4? See https://doc.dovecot.org/2.4.0/core/summaries/settings.html#sieve_pipe_bin_dir

Hm, I guess we could. The reason I left it is because the single option isn't composable, you can set it in one place and that's it, which is the reason these options were there in the first place. In contrary to the other ones that are disallowed with 2.4 because the new config format does make them composable.

> I seem to recall this branch having an `extraConfig` option at some point: do we still want this as an 'escape hatch' / in case someone thinks of something that cannot be done via `settings`?

I removed it earlier today. We have includeFiles for that now.

> that one regex filter was changed (it used to be `builtins.match "[[]definition .*[]].*" name` iirc) - if that's intentional then all good, just wanted to make sure (I can't immediately figure out how I tested this in `nix repl`)

[]] parses as "a character class containing only ]", which is equivalent to just writing ], so I removed the extra [].
