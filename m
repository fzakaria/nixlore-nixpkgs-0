From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.2.0 -> 2.3.0
Date: Thu, 16 Apr 2026 20:57:32 +0000
Message-ID: <510680.c4263367640@nixpkgs.nixlore.dev>
In-Reply-To: <510680@nixpkgs.nixlore.dev>
References: <510680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510680#issuecomment-4263367640
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, it turns out to be more difficult then that and i was a bit premature in opening this PR :sweat_smile:

```
failures:

---- k2v_client::simple::test_simple stdout ----

thread 'k2v_client::simple::test_simple' (74814) panicked at /build/garage-2.3.0-vendor/source-registry-0/rustls-0.23.36/src/crypto/mod.rs:249:14:

Could not automatically determine the process-level CryptoProvider from Rustls crate features.
Call CryptoProvider::install_default() before this point to select a provider manually, or make sure exactly one of the 'aws-lc-rs' and 'ring' features is enabled.
See the documentation of the CryptoProvider type for more information.
            
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- k2v_client::simple::test_special_chars stdout ----

thread 'k2v_client::simple::test_special_chars' (74815) panicked at /build/garage-2.3.0-vendor/source-registry-0/rustls-0.23.36/src/crypto/mod.rs:249:14:

Could not automatically determine the process-level CryptoProvider from Rustls crate features.
Call CryptoProvider::install_default() before this point to select a provider manually, or make sure exactly one of the 'aws-lc-rs' and 'ring' features is enabled.
See the documentation of the CryptoProvider type for more information.
            


failures:
    k2v_client::simple::test_simple
    k2v_client::simple::test_special_chars

test result: FAILED. 37 passed; 2 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4.02s
```
