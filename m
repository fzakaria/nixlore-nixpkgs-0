From: "mveril" <mveril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyscf: support aarch64-linux
Date: Sun, 23 Aug 2026 16:24:16 +0000
Message-ID: <553667.c5387041753@nixpkgs.nixlore.dev>
In-Reply-To: <553667@nixpkgs.nixlore.dev>
References: <553667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667#issuecomment-5387041753
X-GitHub-Login: mveril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an important difference between the upstream PySCF wheel and the Nixpkgs package. The
  upstream wheel uses binaries produced in PySCF’s build environment, potentially with bundled
  native libraries. Nixpkgs builds PySCF from source against Nixpkgs-provided BLAS, libcint, Libxc,
  and XCFun libraries using `BUILD_LIBCINT=0`, `BUILD_LIBXC=0`, and `BUILD_XCFUN=0`.

  Therefore, passing the tests with the upstream aarch64 wheel does not guarantee identical numerical results with the Nixpkgs build. The observed differences may come from the XCFun or Libxc versions and build options, or from architecture-specific floating-point behavior.

The most relevant next steps seem to be:

  1. Compare the XCFun and Libxc versions and build options used by the upstream wheel and Nixpkgs.
  2. Rebuild PySCF with its bundled XCFun and compare the results with the Nixpkgs-provided XCFun.
  3. Ask upstream whether the observed aarch64 differences are within the expected numerical tolerance.
Depending on the outcome, we could fix a dependency mismatch, adjust the tolerances upstream, or keep a narrow aarch64-linux exclusion in disabledTests if the differences are harmless and unavoidable.
Which approach would be preferred for Nixpkgs
