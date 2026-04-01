From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Wed, 01 Apr 2026 20:44:34 +0000
Message-ID: <504226.r4046955996@nixpkgs.nixlore.dev>
In-Reply-To: <504226@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#pullrequestreview-4046955996
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go further than Emily's suggestion and keep this at `canokeySupport ? false`. The test can just set `qemu.package = hostPkgs.qemu_test.override { canokeySupport = true; }`. That's a one-line change.

Here's why I feel strongly about this: the vendored crypto situation in canokey-qemu is rougher than it looks at first glance.

canokey-crypto doesn't just vendor mbedTLS. It vendors [TF-PSA-Crypto](https://github.com/Mbed-TLS/TF-PSA-Crypto) and then applies a [454-line patch](https://github.com/canokeys/canokey-crypto/blob/main/tf-psa-crypto-ed25519.patch) adding Ed25519/Edwards curve support. That patch is by Pol Henarejos, the canokey maintainer, who submitted essentially the same work upstream as [Mbed-TLS/mbedtls#5819](https://github.com/Mbed-TLS/mbedtls/pull/5819) in 2022. An external reviewer found what look like real problems with it. It reuses ECDSA API patterns for EdDSA (which has a fundamentally different signing model) and uses the "slowest possible scalar multiplication" approach. The mbedTLS maintainers said they're unlikely to have bandwidth to review, and the PR has been sitting untouched for 3+ years. The original Ed25519 feature request ([Mbed-TLS/mbedtls#2452](https://github.com/Mbed-TLS/mbedtls/issues/2452)) goes back to 2018.

On top of the held patch, canokey-crypto uses `#define MBEDTLS_ALLOW_PRIVATE_ACCESS` to call about 40 internal mbedtls functions directly, including MPI arithmetic, ECP internals, RSA context manipulation, rather than going through the stable PSA API. Only hashing and AES use the proper public interface. So even without the Ed25519 question, you can't swap in a system mbedTLS; the code is tightly coupled to private, unstable internals.

I know the vendored code is dead unless someone passes `-device canokey`, but keeping `canokeySupport ? false` and having the one test that needs it opt in seems like the right default given the state of this dependency.

------

That said, this is quite useful in the some select NixOS tests, and I want to make use of it... so I want to merge this, just without the on-by-default.
