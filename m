From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Tue, 28 Jul 2026 14:30:02 +0000
Message-ID: <510342.rc3666403973@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3653573296@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3653573296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3666403973
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +
> +/// Populate `previous-userborn.json` from `declarative-{users,groups}`.
> +///
> +/// Under `mutableUsers`, userborn diffs the current config against the
> +/// previous one to decide which entries to lock/drain vs leave alone.
> +/// Without a previous config on the first run, formerly-declarative users
> +/// dropped in the same switch would be treated as imperative and left
> +/// enabled. Translate the perl script's declarative-{users,groups} into

We can run into an issue with mutable users if a user that was managed in the previous (perl-managed) generation, was remove as the same time that the user switched to userborn. Userborn will then assume that this is a non-declarative user and keep it enabled, even though it was removed from the config. To close this gap, we need to generate the config file that will tell userborn if a user was declarative or not.

I guess this is a very uncommon situation, but it seemed more appropriate to me to guard against it.

We don't need this without mutable users indeed, but it also doesn't harm and it didn't seem worth the complexity to add another boolean flag for a service that should only ever run once anyway, and can hopefully be removed in a couple of nixos releases.
