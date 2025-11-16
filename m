From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Sun, 16 Nov 2025 20:16:05 +0000
Message-ID: <462032.c3539315793@nixpkgs.nixlore.dev>
In-Reply-To: <462032@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#issuecomment-3539315793
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon I applied similar changes to `nonConeMode` and `sparseCheckout`.

I also delegated the `sparseCheckout` stringification to a new attribute `sparseCheckoutText` so that `sparseCheckout` can always be overridden as a list.
Since this would break existing attempts to override `sparseCheckout` with `<pkg>.overrideAttrs`, should this change be considered breaking and merged separately after branch-off?

IIRC, the current supported way to override `fetchgit`-constructed FOD is to use the custom overrider `override`, and the `<pkg>.overrideAttrs` interface is not guaranteed to be stable unless otherwise documented.
