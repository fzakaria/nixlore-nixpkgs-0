From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Sun, 26 Jul 2026 14:43:50 +0000
Message-ID: <542722.c5083969705@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5083969705
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, please be aware of the nextpnr-ecp5 version requirement (assembly.py:766). This does not affect revC at all (in fact revC bitstreams can be built without any ECP5 tools installed), but not having this (unreleased) version of nextpnr-ecp5 for revD nondeterministically breaks the use of certain fast I/O configurations. I've papered over this somewhat for the onboard DRAM but a fixed version of nextpnr really *really* should be used.

In the not too distant future, a similar requirement to run a fixed, unreleased version will be applied to nextpnr-ice40 as well, but with a warning (rather than an error) at runtime. Not all tests will pass without the required version, so if Nix requires all tests to pass then nextpnr-ice40 will have to be upgraded as well.
