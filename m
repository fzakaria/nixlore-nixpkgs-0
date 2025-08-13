From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: test mitmproxy2swagger
Date: Wed, 13 Aug 2025 10:40:59 +0000
Message-ID: <433299.r3115163707@nixpkgs.nixlore.dev>
In-Reply-To: <433299@nixpkgs.nixlore.dev>
References: <433299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433299#pullrequestreview-3115163707
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OfBorg is down, but I've manually verified the test results.

```
machine: must succeed: mitmproxy2swagger -i /root/replay -f flow -o /root/spec -p http://localhost:8000
machine: (finished: must succeed: mitmproxy2swagger -i /root/replay -f flow -o /root/spec -p http://localhost:8000, in 0.84 seconds)
machine: must succeed: sed -i -e 's/- ignore:/- /' /root/spec
machine: (finished: must succeed: sed -i -e 's/- ignore:/- /' /root/spec, in 0.02 seconds)
machine: must succeed: mitmproxy2swagger -i /root/replay -f flow -o /root/spec -p http://localhost:8000
machine: (finished: must succeed: mitmproxy2swagger -i /root/replay -f flow -o /root/spec -p http://localhost:8000, in 0.81 seconds)
machine: must succeed: grep '/counter:' /root/spec
machine: (finished: must succeed: grep '/counter:' /root/spec, in 0.02 seconds)
(finished: run the VM test script, in 28.45 seconds)
```

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
