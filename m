From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Thu, 03 Dec 2026 18:46:19 +0000
Message-ID: <596902.c7388651907@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#issuecomment-7388651907
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akshatagarwl Thanks! Should be fixed now. I added a similar shim as your proposed fix. Although I wonder if we should open an issue/PR for Kani to call with `--native-compiler`.

Also, I already tested this PR against `rustPackages_1_101` to prepare for the rust bump already in `staging` (used 101.0 since 101.1 is not cached yet).

This PR uses a newer Kani version than the latest release but not HEAD. It might be useful to structure the derivation so overrides could easily change the rust toolchain version (provide their own nightly one) and set a custom Kani rev to build.
