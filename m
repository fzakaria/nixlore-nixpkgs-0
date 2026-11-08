From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: 1.8.1 -> 1.8.2
Date: Sun, 08 Nov 2026 21:48:05 +0000
Message-ID: <584976.c6727577968@nixpkgs.nixlore.dev>
In-Reply-To: <584976@nixpkgs.nixlore.dev>
References: <584976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584976#issuecomment-6727577968
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

  crowdsec> testing.tRunner(0x76548ff9b448, 0x1050e4f70)
  crowdsec>       /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2195 +0xc4
  crowdsec> created by testing.(*T).Run in goroutine 1
  crowdsec>       /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2260 +0x3b8
  crowdsec> FAIL  github.com/crowdsecurity/crowdsec/cmd/notification-splunk       0.043s
  crowdsec> FAIL
  error: Cannot build '/nix/store/sk9ywmvrw02l72qw4zjfc5gs74pbb7n6-crowdsec-1.8.2.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/xh6k54hphci7z2pzb8r0ylbd4hrvwn5x-crowdsec-1.8.2
         Last 25 log lines:
         > ?          github.com/crowdsecurity/crowdsec/cmd/notification-slack        [no test files]
         > --- FAIL: TestNotifyTLS (0.00s)
         > panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
         >
         > goroutine 22 [running]:
         > testing.tRunner.func1.2({0x104ffd800, 0x76548ffd7ba0})
         >  /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2125 +0x1a0
         > testing.tRunner.func1()
         >       /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2128 +0x2c8
         > panic({0x104ffd800?, 0x76548ffd7ba0?})
         >        /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/runtime/panic.go:859 +0x120
         > net/http/httptest.newLocalListener()
         >     /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/net/http/httptest/server.go:226 +0xd4
         > net/http/httptest.NewUnstartedServer(...)
         >      /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/net/http/httptest/server.go:284
         > net/http/httptest.NewTLSServer({0x1050d8798, 0x1050e5018})
         >   /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/net/http/httptest/server.go:459 +0x28
         > github.com/crowdsecurity/crowdsec/cmd/notification-splunk.TestNotifyTLS(0x76548ff9b448)
         >        /nix/build/nix-8711-2515581455/source/cmd/notification-splunk/main_test.go:18 +0x38
         > testing.tRunner(0x76548ff9b448, 0x1050e4f70)
         >        /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2195 +0xc4
         > created by testing.(*T).Run in goroutine 1
         >     /nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:2260 +0x3b8
         > FAIL  github.com/crowdsecurity/crowdsec/cmd/notification-splunk       0.043s
         > FAIL
         For full logs, run:
           nix log /nix/store/sk9ywmvrw02l72qw4zjfc5gs74pbb7n6-crowdsec-1.8.2.drv
  1 package failed to build:
  crowdsec
  
  got build log for '/nix/store/sk9ywmvrw02l72qw4zjfc5gs74pbb7n6-crowdsec-1.8.2.drv^*' from 'daemon'
```

So I just added `__darwinAllowLocalNetworking = true;`, let's see how it goes this time
