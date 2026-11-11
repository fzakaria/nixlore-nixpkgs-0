From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runners: unset BindPaths
Date: Wed, 11 Nov 2026 02:00:36 +0000
Message-ID: <563297.c6784783422@nixpkgs.nixlore.dev>
In-Reply-To: <563297@nixpkgs.nixlore.dev>
References: <563297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563297#issuecomment-6784783422
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading that changelog alone I have no clue what the implications would be on my setup.

you would need to set `BindPaths = [ workDir ]` manually if u have `workDir` set, should i include that in the changelog?

> could conditioning the `BindPath` on there not being a systemd prefix (i.e. `%S`) in `workDir` be a decent idea?

for my use case it wouldn't help, since im using `/var/lib/private` directly to work around an `actions/checkout` bug (it doesn't work well with symlinks)

while keeping a default conditional `BindPaths` is a smaller behavioral change, preferring `BindPaths` over other systemd paths like `StateDirectory` feels a bit arbitrary, and checking for e.g. a `%` prefix is not very reliable either as shown by the `/var/lib/private` example
