From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_27: 1.27rc3 -> 1.27.0
Date: Wed, 19 Aug 2026 20:18:46 +0000
Message-ID: <554374.c5347522868@nixpkgs.nixlore.dev>
In-Reply-To: <554374@nixpkgs.nixlore.dev>
References: <554374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554374#issuecomment-5347522868
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin `wakapi` build/test probably flakes:

```
  error: Cannot build '/nix/store/sr92r0zmk9kfmhwwqz383sfhf1m9zf47-wakapi-2.17.5.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/bkhr4145icrqwwmifbas6jxs5gqqc7pm-wakapi-2.17.5
         Last 25 log lines:
         > --- FAIL: TestAuthenticateMiddleware_tryGetUserByOidc_ValidToken (0.00s)
         > panic: runtime error: invalid memory address or nil pointer dereference
         > [signal SIGSEGV: segmentation violation code=0x2 addr=0x48 pc=0x100eaf3fc]
         >
         > goroutine 9 [running]:
         > testing.tRunner.func1.2({0x101539968, 0x101659f30})
         >       /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/testing/testing.go:2123 +0x1a0
         > testing.tRunner.func1()
         >       /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/testing/testing.go:2126 +0x2c8
         > panic({0x101539968?, 0x101659f30?})
         >   /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/runtime/panic.go:859 +0x120
         > github.com/oauth2-proxy/mockoidc.(*MockOIDC).Shutdown(...)
         >       /nix/build/nix-5244-3363098647/source/vendor/github.com/oauth2-proxy/mockoidc/mockoidc.go:138
         > panic({0x101539968?, 0x101659f30?})
         >       /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/runtime/panic.go:859 +0x120
         > github.com/oauth2-proxy/mockoidc.(*MockOIDC).Addr(0x0?)
         >  /nix/build/nix-5244-3363098647/source/vendor/github.com/oauth2-proxy/mockoidc/mockoidc.go:198 +0x18
         > github.com/muety/wakapi/middlewares.TestAuthenticateMiddleware_tryGetUserByOidc_ValidToken(0x457717663b08)
         >  /nix/build/nix-5244-3363098647/source/middlewares/authenticate_test.go:315 +0xc0
         > testing.tRunner(0x457717663b08, 0x1015ba4d8)
         >   /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/testing/testing.go:2193 +0xc4
         > created by testing.(*T).Run in goroutine 1
         >     /nix/store/yc80gss7r296qnsyqcpv4vh8lyqfzgql-go-1.27.0/share/go/src/testing/testing.go:2258 +0x3b8
         > FAIL  github.com/muety/wakapi/middlewares     0.046s
         > FAIL
         For full logs, run:
           nix log /nix/store/sr92r0zmk9kfmhwwqz383sfhf1m9zf47-wakapi-2.17.5.drv

```
