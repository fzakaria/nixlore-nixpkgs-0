From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on (aarch64-)darwin
Date: Sat, 12 Sep 2026 08:26:31 +0000
Message-ID: <562481.c5644724439@nixpkgs.nixlore.dev>
In-Reply-To: <562481@nixpkgs.nixlore.dev>
References: <562481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562481#issuecomment-5644724439
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the `DYLD_INSERT_LIBRARIES` workaround that cachix and hercules use for https://github.com/NixOS/nixpkgs/issues/461651.
Nix's Rosetta probe is interacting poorly with this, causing a recursive loop of `arch` probes.
