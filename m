From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: use gitMinimal; nix-prefetch-git: use normal git
Date: Wed, 18 Mar 2026 19:53:27 +0000
Message-ID: <493713.c4085203850@nixpkgs.nixlore.dev>
In-Reply-To: <493713@nixpkgs.nixlore.dev>
References: <493713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493713#issuecomment-4085203850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, because of the usage in fetch-cargo-vendor it cannot be undone without causing an infinite recursion, so we want to use gitMinimal there.
nix-prefetch-git is also a dependency of nix-update and gitMinimal shouldn't really be part of a final system closure.
