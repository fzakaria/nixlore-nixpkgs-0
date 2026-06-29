From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 3.0.0 -> 3.0.1
Date: Mon, 29 Jun 2026 12:05:43 +0000
Message-ID: <535190.c4832339035@nixpkgs.nixlore.dev>
In-Reply-To: <535190@nixpkgs.nixlore.dev>
References: <535190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535190#issuecomment-4832339035
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amule 2.3.3 already supported Darwin upstream but it was broken in nixpkgs, #530259 not only bumped to `3.0.0` but also fixed it on Darwin. Both these changes have been done in the same commit (I tried fixing it only after bumping, sorry) so in case we have to backport them together.

> Would you guys advice grabbing it from the unstable repo for a more modern release or is it better to wait for 26.11 for a more stable experience?

Personally I usually suggest people to directly use `unstable` for everything but there are scenarios where it can make sense using stable releases. The only difference you would get by waiting amule 3 to be included into a new stable release is that it would be built using against more stable software (like gcc or make) and it would use more stable runtime dependencies. Frankly I would just use `unstable` for everything or pin an `unstable` `pkgs` and use it for Amule in your configuration, in this specific case the NixOS module didn't need to any adjustment for the new release, so it should work flawlessly.

IMO a reason that would absolutely justify a backport is for instance if something was changed in the amule protocol making the pre 3 clients stop to work. Still, if someone wants to backport I've nothing against it, open the PR and I'll approve it.
