From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Thu, 06 Nov 2025 08:15:30 +0000
Message-ID: <456842.c3495770962@nixpkgs.nixlore.dev>
In-Reply-To: <456842@nixpkgs.nixlore.dev>
References: <456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456842#issuecomment-3495770962
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is an overlay that minimizes the number of rebuilds by limiting the change to cosign.

@06kellyjac I tried the workaround above, but it's failing with the same error for me, which indicates that the toolchain version is not the problem here.

```
error: builder for '/nix/store/qgdhy8z62141v3gp4f8j1ga335jy1z3h-cosign-3.0.2.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/cosign
       > buildPhase completed in 1 minutes 24 seconds
       > Running phase: checkPhase
       > ok          github.com/sigstore/cosign/v3/cmd/cosign/cli    0.511s
       > --- FAIL: TestAttestBlobCmdLocalKeyAndCert (0.00s)
       > panic: runtime error: invalid memory address or nil pointer dereference [recovered, repanicked]
       > [signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x2550183]
       >
       > goroutine 38 [running]:
       > testing.tRunner.func1.2({0x299bd80, 0x4edda10})
       >       /nix/store/k60ifxsbjg57jpkwq597li9kg5h5csx8-go-1.25.3/share/go/src/testing/testing.go:1872 +0x237
       > testing.tRunner.func1()
       >       /nix/store/k60ifxsbjg57jpkwq597li9kg5h5csx8-go-1.25.3/share/go/src/testing/testing.go:1875 +0x35b
       > panic({0x299bd80?, 0x4edda10?})
       >       /nix/store/k60ifxsbjg57jpkwq597li9kg5h5csx8-go-1.25.3/share/go/src/runtime/panic.go:783 +0x132
       > github.com/sigstore/cosign/v3/cmd/cosign/cli/attest.TestAttestBlobCmdLocalKeyAndCert(0xc0004b3340)
       >       /build/source/cmd/cosign/cli/attest/attest_blob_test.go:98 +0x2c3
       > testing.tRunner(0xc0004b3340, 0x3175568)
       >      /nix/store/k60ifxsbjg57jpkwq597li9kg5h5csx8-go-1.25.3/share/go/src/testing/testing.go:1934 +0xea
       > created by testing.(*T).Run in goroutine 1
       >     /nix/store/k60ifxsbjg57jpkwq597li9kg5h5csx8-go-1.25.3/share/go/src/testing/testing.go:1997 +0x465
       > FAIL  github.com/sigstore/cosign/v3/cmd/cosign/cli/attest     0.488s
       > FAIL
       For full logs, run:
         nix log /nix/store/qgdhy8z62141v3gp4f8j1ga335jy1z3h-cosign-3.0.2.drv
error: 1 dependencies of derivation '/nix/store/0i4y75sd5ygpzjrvqfawfnlw8i3rbr2j-cosign-3.0.2-fish-completions.drv' failed to build
```
