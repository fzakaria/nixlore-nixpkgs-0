From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulsar-client: disable tests that require a broker
Date: Tue, 10 Nov 2026 12:39:36 +0000
Message-ID: <585565.c6767556185@nixpkgs.nixlore.dev>
In-Reply-To: <585565@nixpkgs.nixlore.dev>
References: <585565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585565#issuecomment-6767556185
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds well yes and no.
i looked deeper into it and it turns out, that the real unit tests never actually ran 😆
The real pulsar unit tests are in the directory ["tests"](https://github.com/apache/pulsar-client-python/tree/main/tests) (notice the trailing "s"!). But the current test config of this derivation is the following
```nix
unittestFlags = [
  "--start-directory=test"
];
```
the trailing "s" is missing, this is the wrong directory. meaning it NEVER actually ran the real pulsar tests, but instead ran some unrelated tests from stdlib.
Now guess what the python-updates bump changed: the stdlib tests. Thats why its failing now.

If i change the derivation to use the real tests like this...
```nix
unittestFlags = [
  "--start-directory=tests --pattern=*_test.py"
];
```
... I get the following Connection Refused error:
```
2026-11-10 11:54:38.160 ERROR [140737280661184] ClientConnection:485 | [<none> -> pulsar://localhost:6650] Failed to establish connection to 0.0.0.0:0: Connection refused
```
So yes, the tests are broken and never succeded before. Almost every test needs network access and a running pulsar server, so `doCheck=false` is the correct fix in my opinion.

Heres the full build log so you can verify yourself: [pulsar-real.log](https://github.com/user-attachments/files/34629475/pulsar-real.log)
