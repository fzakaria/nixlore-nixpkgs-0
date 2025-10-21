From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Tue, 21 Oct 2025 03:53:19 +0000
Message-ID: <453782.c3424567711@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3424567711
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been looking at this tonight (using latest staging, so 10.2p1). Annoyingly, it fails after ~10 minutes on the same PKCS#11 test always (agent-pkcs11-restrict.sh), and running it using `genericBuild` seems to do something else (maybe because I have a ssh-agent running?)

```
run test agent-pkcs11-restrict.sh ...
unrestricted keys
Could not add card "/nix/store/yisajxzpr7kgj0bmsy9as9qh8q5ncyrq-softhsm-2.6.1/lib/softhsm/libsofthsm2.so": agent refused operation
FATAL: failed to add keys
make[1]: *** [Makefile:239: t-exec] Error 1
make[1]: Leaving directory '/build/openssh-10.2p1/regress'
make: *** [Makefile:787: t-exec] Error 2
```

Reliably it only seems to fail on this one though. Investigating.
