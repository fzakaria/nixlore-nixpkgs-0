From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Mon, 04 May 2026 06:55:01 +0000
Message-ID: <514826.rc3179821940@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3178850327@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3178850327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3179821940
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yb.nix b/nixos/tests/yb.nix

@SuperSandro2000 : looking at packages like ringboard and alacritty, the standard pattern seems to be:
- nixos/tests/yb.nix registered in all-tests.nix as yb = runTest ./yb.nix;                                                                                                 
- package.nix references it back as tests.integration = nixosTests.yb

For this to work without duplicating derivations, nixos/tests/yb.nix would need to receive ybPivHarnessTests and testFixtures as arguments — either via callPackage in all-tests.nix (passing pkgs.yb.passthru.*), or by exporting them from package.nix's passthru.

Is that the intended direction? Or is callPackage from package.nix only (skipping all-tests.nix) acceptable here?
