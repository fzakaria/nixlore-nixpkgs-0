From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default Rust `checkType` to `debug`
Date: Sat, 21 Feb 2026 13:30:44 +0000
Message-ID: <491095.c3938783800@nixpkgs.nixlore.dev>
In-Reply-To: <491095@nixpkgs.nixlore.dev>
References: <491095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491095#issuecomment-3938783800
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bottom-line I think having `checkType` at least is valuable because this still seems to have speed-ups for some packages.

Have you checked which percentage of rust packages in nixpkgs is actually being slower because of that? If there's a majority nowadays doing LTO, flipping the default probably makes sense.

> or it needs to be able to dynamically adjust for packages with full LTO enabled

Oh yeah, that's another option that I think might make sense: if `checkType` is `null` (i.e. "unset") at eval-time decide based on what is in Cargo.toml configured for `$buildType` 👍
