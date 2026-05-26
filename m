From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Tue, 26 May 2026 10:26:51 +0000
Message-ID: <453273.c4543387965@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-4543387965
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm in favor of including build support for FIPS for testing, but including OpenSSL 3.1.2 ATM with many unfixed CVEs seams not like the right choice (https://openssl-library.org/news/fips-cve/index.html). Please also note, that you need to use a OpenSSL library build with a fixed hash of the .so file, when doing FIPS certification. So you'll likely want to include some fixed externally build shared object when doing this.

FIPS is about compliance, not security. It's an expensive and slow process, which is why the latest validated version is 3.1.2. And yet, anyone seeking an ATO (Authorization to Operate) to run software on government networks (via e.g. [FedRAMP](https://en.wikipedia.org/wiki/FedRAMP), [DoD IL5](https://learn.microsoft.com/en-us/compliance/regulatory/offering-dod-il5), etc, needs to run FIPS-compliant software. I guess it's up to the operator to backport security patches.

So I would agree in not exposing 3.1.2 generally in nixpkgs; I can scope that to just the fips build.

`openssl_fips` is specifically for a small subset of people using Nix within the context of software for the U.S. and Canada governments, and any other agencies that follow [NIST SP 800-37](https://csrc.nist.gov/pubs/sp/800/37/r2/final), the [Cryptographic Module Validation Program (CMVP)](https://www.nist.gov/programs-projects/cryptographic-module-validation-program-cmvp), etc.
