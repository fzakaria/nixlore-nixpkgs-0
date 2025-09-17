From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Wed, 17 Sep 2025 10:54:17 +0000
Message-ID: <442505.c3302438942@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3302438942
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `CI=true` for for all pnpm packages has other side effects that make some builds fail. For example `equibop` runs `electron-builder` that creates a warning normally, and treats that warning as an error when `CI` is set.

There are not that many of these cases and I think we could deal with them now, but when adding future packages, it can cause similar issues and frustrations for package maintainers.

I think we should only set this variable for `pnpm prune` for each package. What do you think @Scrumplex ?

Best would be a pnpm scoped env var like `PNPM_CI`.
