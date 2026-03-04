From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: allow passing extra optionsFormat args
Date: Wed, 04 Mar 2026 14:48:07 +0000
Message-ID: <496558.c3998020704@nixpkgs.nixlore.dev>
In-Reply-To: <496558@nixpkgs.nixlore.dev>
References: <496558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496558#issuecomment-3998020704
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right approach:

* It doesn't really make sense to make `option` overridable, since it's entirely dependent on the option name.
* `explicitBool` and `formatArg` are already being passed directly to the option format.

This leaves `sep` as the only attribute where overriding makes sense. #495240 solves the same problem, and it allows the value of `sep` to be different depending on the option name, which is necessary in some cases.
