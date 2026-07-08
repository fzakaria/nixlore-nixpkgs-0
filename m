From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Wed, 08 Jul 2026 14:46:29 +0000
Message-ID: <539623.c4916025718@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4916025718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking that investigation off my backlog.

I seem to be running repeatedly into this test failure. Wondering if that is truly broken in our sandbox or just racy.

```
evcc> ok      github.com/evcc-io/evcc/server/eebus    0.018s
evcc> [eebus ] INFO 2026/07/08 14:45:23 Local SKI: 93ae2d63b2ac45283d9381619927ce743dbbd10f
evcc> [eebus ] DEBUG 2026/07/08 14:45:23 mdns: Avahi provider failed, attempting Zeroconf fallback:avahi provider failed to start (interfaces: 1, autoReconnect: false)
evcc> --- FAIL: TestEEBus (0.11s)
evcc>     cs_test.go:40: 
evcc>                 Error Trace:    /build/source/server/eebus/test/cs_test.go:40
evcc>                 Error:          Received unexpected error:
evcc>                                 failed to start mDNS: failed to register _ship._tcp service: could not determine host IP addresses
evcc>                 Test:           TestEEBus
evcc>                 Messages:       instance
evcc> [eebus ] INFO 2026/07/08 14:45:23 Local SKI: 9cc8e1148b647f3c87c5cba44c259a5a9b81d610
evcc> [eebus ] DEBUG 2026/07/08 14:45:23 mdns: Avahi provider failed, attempting Zeroconf fallback:avahi provider failed to start (interfaces: 1, autoReconnect: false)
evcc> --- FAIL: TestShipPairing (0.10s)
evcc>     pairing_test.go:142: 
evcc>                 Error Trace:    /build/source/server/eebus/test/pairing_test.go:142
evcc>                 Error:          Received unexpected error:
evcc>                                 failed to start mDNS: failed to register _ship._tcp service: could not determine host IP addresses
evcc>                 Test:           TestShipPairing
evcc>                 Messages:       instance
evcc> FAIL
evcc> FAIL    github.com/evcc-io/evcc/server/eebus/test       0.359s
evcc> FAIL
```

Also, can you make sure to check at least the checkboxes for contributing and the LLM policy?
