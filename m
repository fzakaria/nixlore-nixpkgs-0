From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: properly skip gettext on musl
Date: Sun, 04 Oct 2026 18:58:40 +0000
Message-ID: <569476.r5407687175@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476#pullrequestreview-5407687175
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good now, thank you!

Now I understand a bit more about the logic, I wonder if it's actually worth adding a `withGettext` parameter, similar to the other parameters in the package definition, with a default value of `!stdenv.hostPlatform.isMusl`. We could then test that value everywhere we're currently testing `stdenv.hostPlatform.isMusl`. That'd give us a good single place to explain why we're disabling gettext on musl, and has the additional advantage that we could disable gettext for the non-musl `gitMinimal` package, where I expect it also adds to the closure size with very minimal benefit.

If you want to make that change in this PR, probably as a separate commit, I'd be very happy. If you'd rather not deal with that, I'll make a note to follow up after this PR with one of my own to achieve that.

Reviewed-by: me-and <me-and@users.noreply.github.com>
