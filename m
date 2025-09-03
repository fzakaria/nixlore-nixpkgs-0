From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 03 Sep 2025 18:42:04 +0000
Message-ID: <439314.c3250354579@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3250354579
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be easiest to land this change without changing anything about the existing "pie" flag, since our darwin and pkgsLLVM stdenvs already opportunistically turn on pie and this PR merely aligns GCC toolchains.

Does that make sense? It'd leave followup work of deprecating the flag (probably accepting it and warning that it's a no-op for 1 release cycle) and treewide removal of its usage in hardeningDisable calls.
