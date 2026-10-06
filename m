From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reader: install shell completions
Date: Tue, 06 Oct 2026 12:05:52 +0000
Message-ID: <570757.c6015858008@nixpkgs.nixlore.dev>
In-Reply-To: <570757@nixpkgs.nixlore.dev>
References: <570757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570757#issuecomment-6015858008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need networking for darwin in the sandbox?

```
[6](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/37457047953/job/112247187736#step:6:598)
  reader> buildPhase completed in 53 seconds
  reader> Running phase: checkPhase
  reader> ok      xn--gckvb8fzb.com/reader/cmd    0.072s
  reader> --- FAIL: TestFromHTTP (0.00s)
  reader> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
  reader> 
  reader> goroutine 188 [running]:
  reader> testing.tRunner.func1.2({0x105d33e40, 0x3e65f0b92980})
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:1974 +0x1a0
  reader> testing.tRunner.func1()
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:1977 +0x318
  reader> panic({0x105d33e40?, 0x3e65f0b92980?})
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/runtime/panic.go:860 +0x12c
  reader> net/http/httptest.newLocalListener()
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/net/http/httptest/server.go:72 +0xd4
  reader> net/http/httptest.NewUnstartedServer(...)
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/net/http/httptest/server.go:120
  reader> net/http/httptest.NewServer({0x105ec4640, 0x3e65f0b92940})
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/net/http/httptest/server.go:107 +0x28
  reader> xn--gckvb8fzb.com/reader/crawler.TestFromHTTP(0x3e65f0c30008)
  reader>         /nix/build/nix-4013-413556087/source/crawler/crawler_test.go:143 +0x88
  reader> testing.tRunner(0x3e65f0c30008, 0x105ebb6c0)
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:2036 +0xc4
  reader> created by testing.(*T).Run in goroutine 1
  reader>         /nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:2101 +0x3a8
  reader> FAIL    xn--gckvb8fzb.com/reader/crawler        0.081s
  reader> FAIL
  error: Cannot build '/nix/store/ikdga9dj7951iwg4dix4n48xr8j6sclp-reader-0.6.1.drv'.
```
