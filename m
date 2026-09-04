From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: forced ACME and TLS
Date: Fri, 04 Sep 2026 15:53:13 +0000
Message-ID: <559729.c5543050149@nixpkgs.nixlore.dev>
In-Reply-To: <559729@nixpkgs.nixlore.dev>
References: <559729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559729#issuecomment-5543050149
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remote PostgreSQL is another example of the same problem, the module uses `config.services.postgresql.package`, which should check for wether postgresql is actually enabled and then fallback to `pkgs.postgresql` I guess.

All this stuff will probably get easier with [RFC 0189](https://github.com/NixOS/rfcs/pull/189), but that's still to be seen.

My problem with these degrees of freedom is that I also want them to be automatically tested. This will make the NixOS integration test more complicated. See e.g. Mastodon as an example, which tests both local and remote databases.
