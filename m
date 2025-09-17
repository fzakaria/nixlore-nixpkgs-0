From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 17 Sep 2025 14:42:45 +0000
Message-ID: <435964.rc2355775490@nixpkgs.nixlore.dev>
In-Reply-To: <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355775490
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix

> With single digit usage and no discernible tests, keeping fetchFromSavannah becomes a maintenance burden when it can easily be removed.

I do not buy it.

> single digit usage

There are valid use cases as [discussed][1] which will introduce about 1500 usages of `fetchFromSavannah`.

> no discernible tests

I guess fetchers like `fetchFromSavannah`, `fetchFromGitHub`, `fetchFromGitLab`, `fetchFromGitea` and more do not have tests because they are thin wrappers of `fetchzip`.  We can always add tests if needed.

> when it can easily be removed

No, it cannot.  See this [discussion][1].

> keeping fetchFromSavannah becomes a maintenance burden

I do not really see why it is a maintenance burden. Do you mean mainitenance like #427024?  To be clear, #427024 is not necessary because the old url will be 302ed to the new url.  No need to change url on the client side.

I would like to take the maintenance of `fetchFromSavannah`.

[1]: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294682124
