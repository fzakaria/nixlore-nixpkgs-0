From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:58:02 +0000
Message-ID: <503470.r4010356358@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#pullrequestreview-4010356358
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm skeptical of building from source because this (fingerprinting) is a *really hard domain* that very few people fully understand. I'm generally opposed to Nixpkgs distributing from source because one of the main purposes of Mullvad Browser is fingerprinting protection, and there are an incredible number of places to go wrong. A single minor difference could put Nixpkgs builds in a completely different bucket than the rest of Linux users, hurting the entire premise of "blending into a crowd"/"anonymity loves company". Even if you were to match every value on a test, I don't think that's comprehensive enough for us to distribute a possibly-distinct build of a browser that is *designed* for this. It might make sense if we were just running `tor-browser-build`, but this isn't doing that, and there'd be no reason for such a thing to be in Nixpkgs since it doesn't reuse any of the toolchain/ecosystem. (I'm going to review anyway though.)

This is also not a full review, I haven't built or anything yet. This is just a few things that immediately stuck out from when I experimented with this build for Tor Browser myself. I might find the time to do a more comprehensive one later.

In terms of fingerprinting, I would also look at https://arkenfox.github.io/TZP compared to a binary build; it's one of the best resources for comparing fingerprints across Gecko-based browsers.
