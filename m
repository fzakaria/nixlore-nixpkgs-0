From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Tue, 03 Mar 2026 11:00:36 +0000
Message-ID: <491741.c3990253865@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-3990253865
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There could theoretically be users who are still on mdbook <0.5, that are using it, so I'm not sure what the correct approach is
>
> No, not on master/unstable. We did ship 0.4.52 in 25.11, but unstable is on mdbook 0.5.2. And we don't support mixing different releases.
>
> So dropping the old one seems fine. If it's the spiritual successor, replacing it would also be fine. A note in the release note would be correct then, though

I've tried adding a commit to drop `mdbook-linkcheck`, but it turns out it's used in a bunch of places in nixpkgs itself: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+mdbook-linkcheck&type=code

However, if the builds for these things are still working (which I guess has been checked, as it's the manual, lix, and nix itself), then it seems like the dependency is maybe not needed.

Should I try to resolve this in this PR or is this a bigger effort?
