From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Wed, 08 Jul 2026 21:30:31 +0000
Message-ID: <538322.c4919392473@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4919392473
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my personal deriv I actually just keep a separate option called noDecor, it works but in this instance it would not be cached by the cachix. This could be solved by making an unwrapped stremio package, and then a wrapped one for adding flags, but this seems much more complicated than is really required.

In case you're referring to https://nix-community.cachix.org, stremio-linux-shell currently isn't in there anyway because it's marked as `unfree` in nixpkgs due to `server.js` (and not `unfreeRedistributable`, which would allow it to be cached AIUI). Although if we were to create an `*-unwrapped` derivation, we could also simply move `server.js` to be present exclusively in the wrapper closure.

I've opened https://github.com/Stremio/stremio-linux-shell/issues/100 upstream to ask about whether redistributing `server.js` is allowed.

Note that for your specific problem, adding another layer of wrapping and/or `applyPatches` to modify the `.desktop` file and such should also allow you to avoid rebuilding the Rust binary.

> Thanks for keeping this PR up to date - if you haven't already you can drop the link in the pr review matrix channel and hopefully get it merged.

Yes, I was planning on doing that after the mandatory 7 days without a review have passed :)

> Using the nixpkgs merge bot is probably preferable here, though it's only allowed for us lowly maintainers if the original PR is opened automatically by the bot.
> 
> Once the derivation is more stable we could maybe wait for the auto PR so it's faster for us to merge.

Agreed. For the current bump, this wouldn't have worked anyway (besides the build failure) because the previous update script didn't update `cargoHash`, so I fixed that in this PR. So hopefully, the next PR can be opened by r-ryantm.
