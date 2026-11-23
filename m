From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 10:50:36 +0000
Message-ID: <592043.rc4664757696@nixpkgs.nixlore.dev>
In-Reply-To: <592043.patch.25e6788515d5@nixpkgs.nixlore.dev>
References: <592043@nixpkgs.nixlore.dev> <592043.patch.25e6788515d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043#discussion_r4664757696
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
> @@ -123,7 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --replace-fail 'let bin = if there == here && (' 'let bin = if false && ('
>  
>        # The tests use /var/tmp, which the sandbox lacks.
> -      for f in crates/herdr-core/{src/platform/systemd.rs,src/remote/tests.rs,src/runtime/tests.rs,src/viewers/tests.rs,tests/common/mod.rs,tests/m1.rs,tests/macos_distribution.rs}; do
> +      for f in crates/herdr-core/{src/lib.rs,src/platform/systemd.rs,src/remote/tests.rs,tests/common/mod.rs,tests/m1.rs}; do
>          substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
>        done

`src/lib.rs` and `tests/common/mod.rs` only hold the default of the `test_tmp()` helper, and `tests/m1.rs` only a comment. Two tests still hardcode `/var/tmp`:

```suggestion
      # These tests ignore HC_TEST_TMPDIR and use /var/tmp, which the sandbox
      # lacks; drop this once https://github.com/herdrdev/herdr-core/pull/313 is released.
      substituteInPlace crates/herdr-core/src/platform/systemd.rs \
        --replace-fail 'Path::new("/var/tmp").join(format!("hc-policy-' 'crate::test_tmp().join(format!("hc-policy-'
      substituteInPlace crates/herdr-core/src/remote/tests.rs \
        --replace-fail 'std::path::PathBuf::from(format!("/var/tmp/hc-poll-{}"' 'crate::test_tmp().join(format!("hc-poll-{}"'
```
