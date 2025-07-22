From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 13:10:31 +0000
Message-ID: <427437.c3102652854@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3102652854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann @tazjin could you chime in on what the plans / progress are for backporting the recent CVE patches to Nix 2.3?

We have multiple options here:
- Drop Nix 2.3 from nixpkgs, raise `nixVersions.minimum` to the next available version and run the parse check with that at the lower end.
- Temporarily remove the parse check for nix 2.3 in the expectation that **all** `knownVulnerabilities` will be fixed: Only then will we get a cached nix 2.3 again.
- Immediately fix 2.3 and wait for that before the bump here.

In case we drop Nix 2.3, we can't prevent nix 2.3-incompatible syntax from sneaking in anymore and should raise the minimum required nix version to evaluate nixpkgs. IIRC, this will also allow us to remove some cruft around structuredAttrs, because we'll be able to drop support for many intermediate versions, where fixes for that were not backported.
