From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Tue, 18 Aug 2026 19:51:08 +0000
Message-ID: <550208.c5333272841@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5333272841
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  TBH: We have `config.allowlistedLicenses` to allow specific licenses, without allowing all other unfree licenses, so why does CUDA need their own allowed license implementation using `config.allowPredicate` instead of just providing a simple list for 


`allowListedLicenses` compares attrsets, not shortNames; CUDAToolkit consists of 10s of components each of which come with a copy of the same license but e.g. a different URL, so these licenses are not going into `lib.licenses`.

The PR introducing "compound" licenses really should not have changed the signature of `allowUnfreePredicate`.

We're syncing on whether we're ok adding the hack nonetheless...
