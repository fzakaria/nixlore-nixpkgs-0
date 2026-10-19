From: "motdotla" <motdotla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 2.33.0 -> 2.38.0
Date: Mon, 19 Oct 2026 16:14:35 +0000
Message-ID: <575858.c6271759245@nixpkgs.nixlore.dev>
In-Reply-To: <575858@nixpkgs.nixlore.dev>
References: <575858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575858#issuecomment-6271759245
X-GitHub-Login: motdotla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @kaynetik,

> https://github.com/dotenvx/dotenvx/pull/1008 (2.34.0) removes lock up / lock down and the code that unwrapped passphrase-protected locked:<public key>:<payload> private keys. I can't find any handling of locked: values left in 2.38.0, @dotenvx/providers 0.3.8 or @dotenvx/primitives 3.3.1. For someone who already used lock up, is the expected step to run lock down on 2.33.0 before upgrading?

Yes, they would. sorry about that. I did flag it as a breaking change but felt it did not merit a major bump. It was such a new feature and not heavily used. It also just does not play well with this new future we are entering of agents handling a lot of this on behalf of the citizen dev. I don't want agents juggling passwords on behalf of those devs. I want to push them into a better security boundary of gated private keys.

> https://github.com/dotenvx/dotenvx/pull/1028 (2.38.0) makes selectKeyStorage return file when CI is set, --no-create is passed, or stdin or stderr is not a TTY. In 2.33.0 that same early return used the OS secret store whenever native custody was enabled, which requires a supported platform, CI unset, and no DOTENVX_NO_NATIVE=true. So for non-interactive runs outside CI, a new private key that previously went to the OS secret store is now written to .env.keys. Is that the intended default for scripts?

Yes, this will now be the default going forward. It only was writing to OS secret store by default for about a month, and this was a regression on my part.

> 2.34.0 moved key lookup into @dotenvx/providers, which the 2.38.0 lockfile pins at 0.3.8 (published 2026-10-15, npm gitHead 5e3bec74371bad69def005f8f5a6aad9c1f616a6). The npm metadata has no repository field and I couldn't find a matching public repo or tag. Where is the source for that version, so I can review it alongside this bump?

That source is published to npm at this time. You can pull it down with npm pack.
