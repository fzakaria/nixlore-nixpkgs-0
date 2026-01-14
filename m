From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-semver-checks (aarch64-linux)
Date: Wed, 14 Jan 2026 14:38:32 +0000
Message-ID: <475560.c3749871151@nixpkgs.nixlore.dev>
In-Reply-To: <475560@nixpkgs.nixlore.dev>
References: <475560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475560#issuecomment-3749871151
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, now that I look closer, all the failing tests have the term "target_feature" somewhere in their name.

```bash
> cargo test
...
failures:
    query::tests_lints::exported_function_requires_more_target_features
    query::tests_lints::exported_function_target_feature_added
    query::tests_lints::safe_function_requires_more_target_features
    query::tests_lints::safe_function_target_feature_added
    query::tests_lints::safe_inherent_method_requires_more_target_features
    query::tests_lints::safe_inherent_method_target_feature_added
    query::tests_lints::trait_method_target_feature_removed
    query::tests_lints::unsafe_function_requires_more_target_features
    query::tests_lints::unsafe_function_target_feature_added
    query::tests_lints::unsafe_inherent_method_requires_more_target_features
    query::tests_lints::unsafe_inherent_method_target_feature_added
    query::tests_lints::unsafe_trait_method_requires_more_target_features
    query::tests_lints::unsafe_trait_method_target_feature_added
```

So just adding `cargo test -- --skip=target_feature` should fix the problem. I'll open a PR if this works.
