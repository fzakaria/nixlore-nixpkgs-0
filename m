From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Wed, 18 Feb 2026 12:08:22 +0000
Message-ID: <491217.c3920462884@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3920462884
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I should have started with a failing test, but I'm not sure of the best way of reproducing the error, e.g. "check out commit x, force a rebuild with command y, with sandbox=whatever".

Interesting.  It looks like your sandbox profile is missing the change from https://github.com/NixOS/nix/pull/11270.

I take it your build for (4) didn't fail? (it was supposed to)

I'm using nix (Nix) 2.31.3.  I think before that fix, network sandboxing was effectively disabled.

Edit: https://github.com/NixOS/nix/commit/d60c3f7f7c83134b5b4470ed84b6d5ed38e28753 is actually where the sandbox was fixed, and the other PR is a related fix.
