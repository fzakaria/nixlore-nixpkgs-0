From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 19:24:50 +0000
Message-ID: <490782.c3905043467@nixpkgs.nixlore.dev>
In-Reply-To: <490782@nixpkgs.nixlore.dev>
References: <490782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490782#issuecomment-3905043467
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @SFrijters, this PR comes a bit out of the blue for me. Do you have a link to something that explains the structuredAttrs effort, 

This is the tracking issue, which should give an idea of the ongoing effort: https://github.com/NixOS/nixpkgs/issues/205690

> how it interacts with `mkDerivation`, and why moving things into `env` works?

In the future where `__structuredAttrs` is on by default, arguments to `mkDerivation` are no longer exported to the builder shell, but `env` exists explicitly to put generic environment variables.

Currently `__structuredAttrs` is `false` by default and in that case, moving environment variables into `env` is a no-op as they are exported as well - this is just part of an ongoing effort to do some house cleaning and prepare for the future.

If you look at my recent PRs you'll see this is just one of many :)
