From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:38:51 +0000
Message-ID: <487595.r3762539204@nixpkgs.nixlore.dev>
In-Reply-To: <487595@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#pullrequestreview-3762539204
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the derivation, I only have a couple nits, nothing major.

As for the issue with the current derivation, this is mainly caused due to BC using submodules in their 5.x branch of `linphone-sdk`, which leads to having to make multiple requests to their instance during fetching, allowing for more points of failure.

However, starting with 6.0.0, they moved the vast majority of repos into the monorepo directly, so chances are pretty good that fetching the source won't be an issue anymore.

I already did some work to update to 6.0.0 while it was in its RC phase, seeing as it's now released, I'll get on updating the derivations properly. I don't however see any issues in having both `linphone` and `linphone-bin` in nixpkgs, since we have that for certain other packages as well (e.g. `vlc` and `vlc-bin`).
