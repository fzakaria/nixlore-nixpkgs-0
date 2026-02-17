From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_{4,5}.eggDerivation: move env variables into env
Date: Tue, 17 Feb 2026 13:37:41 +0000
Message-ID: <491384.c3914752761@nixpkgs.nixlore.dev>
In-Reply-To: <491384@nixpkgs.nixlore.dev>
References: <491384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491384#issuecomment-3914752761
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a RFC, but https://nix.dev/manual/nix/2.33/language/advanced-attributes#adv-attr-structuredAttrs

In the future where `__structuredAttrs` is on by default, arguments to `mkDerivation` are no longer exported to the builder shell, but `env` exists explicitly to put generic environment variables.

Currently `__structuredAttrs` is false by default and in that case, moving environment variables into `env` is a no-op as they are exported as well - this is just part of an ongoing effort to do some house cleaning and prepare for the future.

If you look at my recent PRs you'll see this is just one of many :)
