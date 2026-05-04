From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Mon, 04 May 2026 06:00:26 +0000
Message-ID: <514826.rc3179618195@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3178850327@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3178850327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3179618195
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yb.nix b/nixos/tests/yb.nix

@SuperSandro2000 for tests.nix: I'd like to move it to nixos/tests/yb.nix but keep the `callPackage ./../../../../../../nixos/tests/yb.nix { inherit ybPivHarnessTests testFixtures; }` wiring from package.nix rather than registering it in all-tests.nix.

The test needs ybPivHarnessTests and testFixtures built in package.nix's passthru block — threading them via nixosTests would require duplicating that logic.

What do you think?
