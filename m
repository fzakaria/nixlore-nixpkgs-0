From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Tue, 12 Aug 2025 21:35:50 +0000
Message-ID: <426260.c3181108905@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3181108905
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's more important to base our deprecations on what was stable. Doing a quick Github search, there are currently [476 uses of `pkgs.lix`](https://github.com/search?q=lang%3Anix+NOT+is%3Afork+pkgs.lix&type=code) and only [101 uses of `lixPackageSets.latest`](https://github.com/search?q=lang%3Anix+NOT+is%3Afork+lixPackageSets.latest&type=code). Anyone using `latest` is opting-in to a version that may not be stable yet.

I don't want to state specific support windows, because I think that's up to the Lix team. My core opinions are:
- Versions that were previously stable should stick around longer. Before removing a version, there should first be a deprecation notice (exceptions can be made for CVEs).
- A version remaining in nixpkgs implies that the Lix team is still providing security fixes for it. If they're not, it should be removed.
- How long old versions persist should reflect how much work the Lix team feels it's able to put into maintaining old versions. If the team feels they can only support old stable versions for one release, then that should be the standard. We don't want bad versions persisting due to overly-optimistic support windows.

Personally, I don't think 2.91 should be removed entirely yet. I'd prefer a deprecation warning for a single release, which reflects that it's only receiving security patches.
