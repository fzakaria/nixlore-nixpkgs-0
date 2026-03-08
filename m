From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Sun, 08 Mar 2026 12:00:15 +0000
Message-ID: <493084.c4018921150@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-4018921150
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed this to instead add `rustcTargetSpec` settings for the `ppc64-elfv1` & `ppc64-elfv2` examples, and added a JSON spec file for the ELFv2 target generated with the help of Rust 1.94.0 on staging (hence still the staging target).

Do we have anything in `/pkgs/top-level/release-cross.nix` that actually checks Rust cross, so there's *some* automated tests of such target specs? Would it make sense to add one (i.e. `fd`)? Rust docs say that the JSON's format isn't stable and should be pinned to a compiler version, so it'd be nice to have some test of this.
