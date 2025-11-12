From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to handle 'external' dependencies?
Date: Wed, 12 Nov 2025 03:46:31 +0000
Message-ID: <452721.c3519773242@nixpkgs.nixlore.dev>
In-Reply-To: <452721@nixpkgs.nixlore.dev>
References: <452721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452721#issuecomment-3519773242
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the wrapper approach as it allows you to inject the external dep without rebuilds. Of course, to actually avoid the rebuild, it needs to be a separate derivation from the main program. The normal way is to have two separate attributes so that either can be overridden (`x` and `x-unwrapped`, or `x-wrapped` and `x`). It has the downside of course doubling up packages (and causing confusion for new users) - I'd be interested in any better approaches in this area.

I lean towards `--prefix` over `--suffix` since it's used far more often, and I believe for good reason - it creates a more reproducible environment. If you want to switch it out, it's easy enough to override the package, that's the flexibility of nixpkgs.

I don't think resholve is ever appropriate - it's still using python 2 (in fact one of less than a dozen (?) packages in all of nixpkgs that use it), underdocumented, and overengineered.
