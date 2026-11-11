From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: unset BindPaths
Date: Wed, 11 Nov 2026 08:40:14 +0000
Message-ID: <563297.c6791244657@nixpkgs.nixlore.dev>
In-Reply-To: <563297@nixpkgs.nixlore.dev>
References: <563297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563297#issuecomment-6791244657
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a related open issue by diving through the git blame and linked it here for attention. It in turn is mentioned by an issue which then links to https://github.com/NixOS/nixpkgs/issues/219080

> you would need to set `BindPaths = [ workDir ]` manually if u have `workDir` set, should i include that in the changelog?

Both in the change log and the `workDir` option description preferably.
Alternatively you could instead document the `lib.mkForce` workaround in the `workDir` option description.

> for my use case it wouldn't help, since im using `/var/lib/private` directly to work around an `actions/checkout` bug (it doesn't work well with symlinks)

I gather you in essence just want a disk-backed work directory instead of one residing in `/run`.

I'm surprised to hear DynamicUser services observe a symlink and not a bind mount. Using `/var/lib/private` directly however seems to me like a layer violation. Perhaps the `systemd.tmpfiles.settings` is a better way to manage the work directory rather than having systemd do it? Not sure how that would interact with dynamic uids though :thinking:

> while keeping a default conditional `BindPaths` is a smaller behavioral change, preferring `BindPaths` over other systemd paths like `StateDirectory` feels a bit arbitrary, 

I feel both alternatives are just as arbitrary. Allowing a `cfg.workDir` without a  `cfg.user` is to me the crux of the issue.

> and checking for e.g. a `%` prefix is not very reliable either as shown by the `/var/lib/private` example

is `%S/private/github-runner-work/${name}` valid? (layer violation yes, but does systemd accept it?)
