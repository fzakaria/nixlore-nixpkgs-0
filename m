From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Fri, 14 Aug 2026 15:37:34 +0000
Message-ID: <552508.c5295204572@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#issuecomment-5295204572
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error for the darwin build
```bash
bulletty> failures:
  bulletty> 
  bulletty> ---- core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace stdout ----
  bulletty> 
  bulletty> thread 'core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace' (63329) panicked at src/core/feed/feedparser.rs:645:57:
  bulletty> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
  bulletty> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  bulletty> 
  bulletty> 
  bulletty> failures:
  bulletty>     core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace
  bulletty> 
  bulletty> test result: FAILED. 77 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
  bulletty> 
  bulletty> error: test failed, to rerun pass `--bin bulletty`
```
we could probably skip that test https://nixos.org/manual/nixpkgs/stable/#disabling-package-tests
```nix
rustPlatform.buildRustPackage {
  # ...
  checkFlags = [
    # reason for disabling test
    "--skip=core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace"
  ];
}
```
