From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Fri, 21 Nov 2025 07:05:26 +0000
Message-ID: <462034.c3561720065@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-3561720065
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The refactoring makes the accumulated `extendDrvArgs` also do the `exclude` job. It saves the calculation steps when composing 2+ layers of extend-with-exclusion.

I realized that this allows us to get rid of the `removeAttrs args excludeDrvArgNames` attribute sets when calculating `<fetchgit/fetchzip>DerivationArgs` without changing the evaluation. Now the overhead (without aggressive dynamic switching) is reduced to 3%.

BTW, the performance overhead with aggressive dynamic switching is now 8%.
