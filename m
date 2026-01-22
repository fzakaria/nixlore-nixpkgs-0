From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufmt: 0-unstable-2025-06-19 -> 0-unstable-2025-12-29
Date: Thu, 22 Jan 2026 05:40:16 +0000
Message-ID: <482140.rc2715378874@nixpkgs.nixlore.dev>
In-Reply-To: <482140.patch.d86dfcb78d91@nixpkgs.nixlore.dev>
References: <482140@nixpkgs.nixlore.dev> <482140.patch.d86dfcb78d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482140#discussion_r2715378874
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
> @@ -3,31 +3,23 @@
> [...]
> -  cargoHash = "sha256-KDXC2/1GcJL6qH+L/FzzQCA7kJigtKOfxVDLv5qXYao=";
> -
> -  # NOTE: Patch follows similar intention upstream https://github.com/nushell/nufmt/commit/35962223fbd4c1a924b4ccfb8c7ad81fe2863b86
> -  postPatch = ''
> -    substituteInPlace tests/main.rs --replace-fail \
> -      'const TEST_BINARY: &str = "target/debug/nufmt";' \
> -      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
> -  '';

restoring this patch and handling the same constant on `test/ground_truth.rs` makes all tests pass.
```nix
  postPatch = ''
    substituteInPlace tests/ground_truth.rs --replace-fail \
      'const TEST_BINARY: &str = "target/debug/nufmt";' \
      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
    substituteInPlace tests/main.rs --replace-fail \
      'const TEST_BINARY: &str = "target/debug/nufmt";' \
      'const TEST_BINARY: &str = "target/${stdenv.hostPlatform.rust.rustcTarget}/release/nufmt";'
  '';
```
