From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 20 Dec 2025 10:03:58 +0000
Message-ID: <469437.c3677683227@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3677683227
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this entirely broke the expectations on any out of tree packages that used `pnpm_X.fetchDeps`, because that now - again, _silently_ - uses pnpm 10, because they're not passing `pnpm`, and there's no backwards-compatible upgrade path. Did we really need to do this?
