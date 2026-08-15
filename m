From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Sat, 15 Aug 2026 14:35:02 +0000
Message-ID: <552508.c5302695605@nixpkgs.nixlore.dev>
In-Reply-To: <552508@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#issuecomment-5302695605
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok, I added `__darwinAllowLocalNetworking = true;` since that allows us to preserve all of upstream's tests, lets see if that works.

seems to fail on the same test, im not sure if maybe there's a tweak for the sandbox profile that could be added so the test dont panic, I remember for wrkflw we had similar issues 
https://github.com/NixOS/nixpkgs/blob/df3e37e6444fcd97320499055aa40c2121418d14/pkgs/by-name/wr/wrkflw/package.nix#L48-L52

```
  bulletty> 
  bulletty> failures:
  bulletty> 
  bulletty> ---- core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace stdout ----
  bulletty> 
  bulletty> thread 'core::feed::feedparser::tests::get_feed_entries_trims_trailing_response_whitespace' (56123) panicked at /nix/build/nix-5435-1667038560/bulletty-0.3.0-vendor/source-registry-0/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
  bulletty> Attempted to create a NULL object.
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
