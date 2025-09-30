From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Tue, 30 Sep 2025 11:23:44 +0000
Message-ID: <435964.c3351515296@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3351515296
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change the documentation to refer to the fact that it downloads a CGit archive and it's more preferable to use fetchurl and a mirror or fetchgit

Agreed.  FYI, `fetchzip` is very similar to `fetchurl` and I think it should also be mentioned.

> let's rename fetchFromSavannah to fetchSavannahSnapshot
> The fetchFromSavannah function interface doesn't expose the same options as fetchFromGit{Hub,Lab,ea} as those can convert themselves to fetchgit if needed. So the name change can help clearly distinguish what the fetcher is expected to do.

I do not think a renaming is justified.

What is your expectation of fetchers?  Why do you only mention fetchFromGit{Hub,Lab,ea} but not other fetchers?  FYI, there are other fetchers like `fetchFromSavannah` and are just thin wrappers of `fetchzip`.  `fetchFromRepoOrCz` is almost identical to `fetchFromSavannah` since it also uses cgit snapshot under the hood.
