From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 11:49:39 +0000
Message-ID: <598551.rc4840270347@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838589756@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838589756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4840270347
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208114939.DOzIelDPctj47LkHWe_OU_g_qfhzLF-YsvrBT6_B7u0@z>

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix

Hmm. Good question. I'm not entirely sure where the line gets drawn about what counts as a breaking change in this regard.

My instinct is that dropping `gitMinimal` from `buildInputs` is at least as much a breaking change as removing it from the package arguments. If someone is overriding the package argument, that's presumably because they're looking for some specific changed behaviour, which won't happen if the package isn't actually used any more. So if we're going to drop it from `buildInputs`, we should drop it from the package arguments so that if something _is_ broken by the change, downstream users have a better chance of noticing it.

That said, I think these are breaking changes in the sense that some downstream interfaces differ, but I'd be very surprised if either the change to `buildInputs` or the package arguments actually breaks anything for anyone. They're breaking changes in theory, but not in practice.

Reviewing [Changes acceptable for releases](https://github.com/NixOS/nixpkgs?tab=contributing-ov-file#changes-acceptable-for-releases), my inclination would be to not backport this PR, since this PR is improving behaviour rather than fixing anything that's currently broken. If we need to backport any of the commits in the PR in future, we can cherry-pick those specific commits where they're required. But I think it's borderline, and I think I'm more risk-averse around backports than most people.
