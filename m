From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Fri, 05 Jun 2026 12:27:18 +0000
Message-ID: <506303.c4631527366@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-4631527366
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding XET support, would it make sense to start with an initial vesion requiring an argument `lfs = true`, and in the future add the support for XET enabled by the default `lfs = false` ?
> 
> `lfs = true` -> current implementation `lfs = false` -> raise an error until implemented `lfs unspecified` -> same as `lfs = false`

I think it would be best to do:
* `backend = "xet"` -> Uses Xet Backend
*  `backend = "lfs"` -> Uses LFS Backend.
* `backend unspecified` -> Default to Xet (as it's the default on huggingface).

because it would make a user potentially confused on what backend the fetcher is using.
