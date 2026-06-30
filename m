From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Tue, 30 Jun 2026 21:42:29 +0000
Message-ID: <537057.rc3501998817@nixpkgs.nixlore.dev>
In-Reply-To: <537057.patch.cda468e67867@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev> <537057.patch.cda468e67867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#discussion_r3501998817
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix

Crazy idea: since this PR causes a massive rebuild, let's also set `__structuredAttrs = true` here to amortize the number of rebuilds. I guess this has a tiny potential of breaking some things, but I think it should be negligible.

--- 

Less crazy idea: set `enableParallelBuilding = false;` here.
Basically same thing as https://github.com/NixOS/nixpkgs/pull/172962/changes#diff-168a1b3fe1c05db77230fc7e1afb3c91ee596f11999743c5e4ef48993164877bR8-R11
