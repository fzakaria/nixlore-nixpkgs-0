From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Thu, 15 Jan 2026 22:32:19 +0000
Message-ID: <459543.c3757211584@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3757211584
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and revamped the PR a bit. Now it's called `meta.packageType` so it more clear of its purpose. I've also gone ahead and make `meta.packageType` more arbitrary. This was done so it's less restrictive & doesn't require more logic to map between different SBOM formats. `meta.packageType` takes a list of attrs of strings. Each element is a different package type that the derivation has. The attribute set keys in each element corresponds to an SBOM format's name in lowercase. This allowed me to expand `lib.packageTypes` so that more of SPDX's "software purposes" could be defined. Though I had to map some to CycloneDX's `file` type since there's not really an arbitrary type for certain things like `documentation` or even just a collection of files. Hopefully this makes things more clear.
