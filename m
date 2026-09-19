From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Sat, 19 Sep 2026 21:57:56 +0000
Message-ID: <564286.c5745595512@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5745595512
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command-not-found module ought not to be careless with path values that don't exist. The original sin here is using a path value that may not exist as an argument to `replaceVarsWith`. If you interpolate a path value that doesn't exist into a string, you get an evaluation error. `escapeShellArg` should not have been deferring that error to run time, and it's good that it no longer does.

It could be the case that it's better for users of command-not-found if they get a run-time error instead of an evaluation error. If so, the command-not-found module should be changed so that the value provided to `replaceVarsWith` is a string value (`"/does-not-exist"` or something) instead of a path value that doesn't exist.
