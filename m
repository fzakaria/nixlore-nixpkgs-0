From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix downloadToTemp & hashedMirrors
Date: Mon, 29 Sep 2025 21:33:35 +0000
Message-ID: <445592.r3281853484@nixpkgs.nixlore.dev>
In-Reply-To: <445592@nixpkgs.nixlore.dev>
References: <445592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445592#pullrequestreview-3281853484
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This was kind of hard to understand, so I improved the code and commit message, I hope this helps:

> ### fetchurl: fix hashedMirrors with downloadToTemp
> 
> `fetchurl` supports `postFetch`, which must not run when fetching from `hashedMirrors`, because they provide pre-built derivation outputs.
> 
> `fetchurl` also supports `downloadToTemp`, which modifies behavior relating to `postFetch`.
> 
> Before this commit, a call like
> 
> ```nix
> fetchurl {
>   url = "...";
>   downloadToTemp = true;
>   postFetch = ''
>     mv "$downloadedFile" "$out"
>   '';
> }
> ```
> 
> would work in normal scenarios, but fail when fetching from `hashedMirrors`, due to how internally `downloadToTemp` was not tied to `postFetch` as closely as it should've been.
> This resulted in an error like
> ```
> builder [...] failed to produce output path
> ```
> 
> This commit fixes this, making `hashedMirror` fetching work even for derivations that have `downloadToTemp` enabled.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
