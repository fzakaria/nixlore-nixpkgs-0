From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution
Date: Thu, 22 Oct 2026 11:49:03 +0000
Message-ID: <566486.c6340002290@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486#issuecomment-6340002290
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This algorithm is still wrong.

- We check whether `$dir` is a symlink, but we forget to check whether any of its ancestors are. We notice `/linkToNixStore` but we miss `/linkToNixStore/lib`.
- For a relative symlink beginning with `..`, we naïvely resolve it textually, forgetting to first resolve a parent that’s a symlink. In that case, the resulting path won’t even point to the same location.

To fix this, we need to walk the whole path from left to right, where *at each step*, we resolve any symlink if we’re outside the store (prepending its target to the to-be-walked half of the path), *and* we resolve any symlink that gets followed by `..` even if we’re inside the store.
