From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fex on non-4K pagesize systems
Date: Sun, 07 Dec 2025 19:49:31 +0000
Message-ID: <468676.c3623100721@nixpkgs.nixlore.dev>
In-Reply-To: <468676@nixpkgs.nixlore.dev>
References: <468676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468676#issuecomment-3623100721
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a known issue due to different page sizes. AFAIK there isn't a standard way to get the page size from `stdenv.hostPlatform`, because e.g. one host platform could have different page sizes (as in this case!).

If IFD was allowed, perhaps I could do a `getconf PAGESIZE` and read the result and use `pageSize == 4096` as the value for `doCheck`.

Although, I have just thought that perhaps I could set `doCheck` as a shell variable somewhere before the `checkPhase` and it would skip it. I'll try to add it today as another commit to https://github.com/NixOS/nixpkgs/pull/468350.
