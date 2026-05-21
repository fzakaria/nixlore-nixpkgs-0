From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: fix build with gcc 15
Date: Thu, 21 May 2026 18:02:31 +0000
Message-ID: <522275.r4339441217@nixpkgs.nixlore.dev>
In-Reply-To: <522275@nixpkgs.nixlore.dev>
References: <522275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522275#pullrequestreview-4339441217
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your patch. I would prefer to point to upstream instead of a third party (FreeBSD). This seems to work on current unstable:
```
# Fix typo in vendored bifrost DataStorage<U> copy constructor exposed by gcc 15.
# https://github.com/pmelsted/bifrost/pull/18
patches = [(fetchpatch2 {
    name = "bifrost-fix-datastorage-sz_link-typo.patch";
    url = "https://github.com/pmelsted/bifrost/pull/18.patch";
    hash = "sha256-FX9VKEkzfPAEmYWoMs189qSL4rM6/pCF4QR82zp/eWU=";
    stripLen = 1;
    extraPrefix = "ext/bifrost/";
})];
```
