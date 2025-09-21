From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Sun, 21 Sep 2025 15:59:12 +0000
Message-ID: <442408.c3316084699@nixpkgs.nixlore.dev>
In-Reply-To: <442408@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#issuecomment-3316084699
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up work scoped out for this PR:

I think `systemd.services.print-host-key` should be factored out into a separate module. It's not EC2-specific, but useful on any platform with an externally machine-readable serial log.
If anything, it's `ssh/sshd.nix`-adjacent, so around there would be a natural location.

(And in a modular service, it would even be part of the `sshd` service module as a sub-service, but that's not relevant for now)
