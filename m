From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-fobject-determinism` is enabled by default in the generic Haskell package builder
Date: Wed, 13 May 2026 12:23:26 +0000
Message-ID: <517443.c4440921894@nixpkgs.nixlore.dev>
In-Reply-To: <517443@nixpkgs.nixlore.dev>
References: <517443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517443#issuecomment-4440921894
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pass `enableObjectDeterminism = false;` yourself if necessary. In general, we are our own packaging effort with our own priorities. Since reproducible builds are a major goal, we enable this flag even though it has some drawbacks (like longer compilation times).

> It is a GHC panic in 9.12.2 that occurs in the additional renaming pass that `-fobject-determinism` enables. I don't think we can fix this in nixpkgs..

Can you give more details here? I have not observed this, though it may no longer be an issue as we are defaulting to a (patched) 9.12.3.
