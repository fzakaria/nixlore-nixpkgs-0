From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Sat, 16 Aug 2025 14:34:02 +0000
Message-ID: <433199.c3193709560@nixpkgs.nixlore.dev>
In-Reply-To: <433199@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#issuecomment-3193709560
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the tests are failing on Darwin. Should we just disable checks for Darwin?

Damn, we've put a lot of energy to try get the tests to run on Mac in the helm-values-schema-json repo in normal GitHub Actions (non-sandboxed). The panic says it's failing to bind port `0`, which is used by the Go httptest package

```
       >     --- FAIL: TestHTTPLoader_Error/invalid_undefined_content (0.01s)
       > panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
       >     panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

       >
       > goroutine 37 [running]:
       > testing.tRunner.func1.2({0x1902340, 0xc0003d49d0})
       >      /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1734 +0x21c
       > testing.tRunner.func1()
       >       /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1737 +0x35e
       > panic({0x1902340?, 0xc0003d49d0?})
       >    /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/runtime/panic.go:792 +0x132
       > net/http/httptest.newLocalListener()
       >     /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:71 +0xda
       > net/http/httptest.NewUnstartedServer(...)
       >       /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:119
       > net/http/httptest.NewServer({0x19e0f20, 0xc0003bc420})
       >       /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/net/http/httptest/server.go:106 +0x25
       > github.com/losisin/helm-values-schema-json/v2/pkg.TestHTTPLoader_Error.func1(0xc000316a80)
       >     /nix/build/nix-build-helm-schema-2.2.1.drv-3364-1680932885/source/pkg/loader_test.go:730 +0xec
       > testing.tRunner(0xc000316a80, 0xc0003100f0)
       >      /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1792 +0xf4
       > created by testing.(*T).Run in goroutine 405
       >   /nix/store/b72n20ixzl5ja9vciwahkr30bhmsn5jc-go-1.24.5/share/go/src/testing/testing.go:1851 +0x413
       > FAIL  github.com/losisin/helm-values-schema-json/v2/pkg       1.140s
```

Searching for this I found https://github.com/NixOS/nix/issues/11269 which says that `__darwinAllowLocalNetworking` could maybe solve this.

Though looking at some other Go projects some, like kubevpn, seem to be disabling their HTTP tests on darwin because `__darwinAllowLocalNetworking` allegedly are not helping.

https://github.com/NixOS/nixpkgs/blob/e87049256ba6713fdefc6113b6116e24de501a8f/pkgs/by-name/ku/kubevpn/package.nix#L47-L55

So if `__darwinAllowLocalNetworking` doesn't help then we could try disable the HTTPLoader tests on darwin.
