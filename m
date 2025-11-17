From: "schemar" <schemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tealdeer 1.8.1: Test faillure on macOS
Date: Mon, 17 Nov 2025 18:50:23 +0000
Message-ID: <462177.c3543391978@nixpkgs.nixlore.dev>
In-Reply-To: <462177@nixpkgs.nixlore.dev>
References: <462177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462177#issuecomment-3543391978
X-GitHub-Login: schemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it's `test_custom_patch_appends_to_common`
```
error: Cannot build '/nix/store/1wxgvpn7wcrv9y09g7vvlhh7xypnn092-tealdeer-1.8.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/mzvwbmndz8m28krkm9maijr6gvfcjngg-tealdeer-1.8.1
       Last 25 log lines:
       > test test_show_title_config ... ok(B
       > test test_setup_seed_config ... ok(B
       > test test_search_language_precedence ... ok(B
       >
       > failures:
       >
       > ---- test_custom_patch_appends_to_common stdout ----
       >
       > thread 'test_custom_patch_appends_to_common' panicked at /private/tmp/nix-build-rustc-1.90.0.drv-1/rustc-1.90.0-src/library/core/src/ops/function.rs:253:5:
       > Unexpected failure.
       > code=<interrupted>
       > stderr=```""```
       > command=`env -u EDITOR -u LANG -u LANGUAGE -u NO_COLOR -u TEALDEER_CACHE_DIR TEALDEER_CONFIG_DIR="/nix/var/nix/builds/nix-98267-2496425165/.tldr.testJajN5i/.config" "/nix/var/nix/builds/nix-98267-2496425165/source/target/aarch64-apple-darwin/release/tldr" "inkscape-v2" "--color" "never"`
       > code=<interrupted>
       > stdout=""
       > stderr=""
       >
       >
       >
       > failures:
       >     test_custom_patch_appends_to_common
       >
       > test result: FAILED(B. 37 passed; 1 failed; 0 ignored; 0 measured; 11 filtered out; finished in 98.81s
       >
       > error: test failed, to rerun pass `--test lib`
```
EDIT: Now it passes without changing the flake's inputs.
