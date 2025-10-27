From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Mon, 27 Oct 2025 21:37:13 +0000
Message-ID: <455637.c3453431411@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3453431411
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped `@args` and `...` within fetchgit since we only need to accept `passthru` explicitly. This keeps it minimal and avoids typo prone issues that `...` could introduce. I originally included it to match `fetchzip`'s pattern but it is used in a different way entirely.

> BTW, there are at least three competing implementation addressing this issue.

We all take a similar approach, #294329 never included `...` and after feedback this PR also avoids it now.

> Your proposal inspires me to reconsider its possibility.

@ShamrockLee your `extendMkDerivation` approach can be built on this change! We need:
1. both fetchers to accept the same interface (`passthru`, `meta`, etc)
2. attributes to move through the construction pipeline
3. derivations to preserve these attributes

This provides all of the above, and with `fetchgit` accepting `passthru`, an `extendMkDerivation` based refactor becomes feasible.
