From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 26 Jul 2025 21:50:20 +0000
Message-ID: <428076.c3123424833@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3123424833
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it makes sense to think of this as a reference implementation for checking eval compatibility (etc) without actually caring about CVEs in CI.

Would it be reasonable to drop nix 2.3 from `pkgs` and move the package into the `ci/` subtree? If the nix team are only wanting to maintain default and latest, then this probably makes sense.

Or if we wish to keep it in pkgs for now, it could remain marked insecure and/or be deprecated there, but CI usages could override or directly `callPackage` the package, _without_ marking it as insecure.
