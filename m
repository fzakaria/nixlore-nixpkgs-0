From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitMinimal: add rust support
Date: Sun, 27 Sep 2026 07:23:51 +0000
Message-ID: <566516.c5853774776@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516#issuecomment-5853774776
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other other alternative is we pin an old version of Git for the Rust bootstrap that doesn't require Rust.

Adding Rust as a requirement is only one of the breaking changes that's coming in Git 3.0, I believe Git 2.99 is expected to be supported in parallel by upstream Git for at least a short while, and I expect will receive at least some degree of community support for at least a year or so. I fully expect Nixpkgs will get a `git2` package for a while. That'll mean we have a reasonably easy escape route here for at least as long as Git 2.99 has upstream support.

That said, I've a strong preference for not relying on Git 2.99 indefinitely: even if it's only used during the Rust bootstrap, that's a potentially significant maintenance burden once upstream support is removed. And since I'd prefer to not rely on Git 2.99 indefinitely, I'd ideally prefer to never rely on it in the first place.
