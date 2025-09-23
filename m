From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intelli-shell:_0.2.7_=E2=86=92_3.1.0?=
Date: Tue, 23 Sep 2025 13:39:32 +0000
Message-ID: <445490.rc2372381903@nixpkgs.nixlore.dev>
In-Reply-To: <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
References: <445490@nixpkgs.nixlore.dev> <445490.patch.6cd8b9babc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445490#discussion_r2372381903
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -11,21 +11,36 @@
> [...]
> +  # Run tests in debug mode because some structs/enums only derive Debug + PartialEq under debug_assertions.
> +  # Skip a few completion tests that are known to fail in the Nix build environment due to missing fixtures
> +  # or environment differences, while the rest of the tests pass reliably.
> +  checkPhase = ''
> +    cargo test --tests -- --skip utils::completion::tests::test_resolve_completions_returns_all_results_including_duplicates \
> +                       --skip utils::completion::tests::test_resolve_completions_with_mixed_success_and_failure \
> +                       --skip utils::completion::tests::test_resolve_completions_with_multiple_errors
> +  '';

I think this overrides the entire hook. How about

```suggestion
  # Skip a few completion tests that are known to fail in the Nix build environment due to missing fixtures
  # or environment differences, while the rest of the tests pass reliably.
  checkFlags = [
    "--skip=utils::completion::tests::test_resolve_completions_returns_all_results_including_duplicates"
    "--skip=utils::completion::tests::test_resolve_completions_with_mixed_success_and_failure"
    "--skip=utils::completion::tests::test_resolve_completions_with_multiple_errors"
  ];
```
