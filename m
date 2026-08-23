From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test driver documentation regressed on machine type specific args
Date: Sun, 23 Aug 2026 00:27:21 +0000
Message-ID: <554658.c5383369396@nixpkgs.nixlore.dev>
In-Reply-To: <554658@nixpkgs.nixlore.dev>
References: <554658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554658#issuecomment-5383369396
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what makes this kinda difficult to discuss in terms of idiomatic OOP is that in idiomatic OOP languages like Java, `def start()` and `def start(allow_reboot)` would be two different methods. Python just supports merging both into a `def start(allow_reboot=False)`, which essentially results in `def start(): start(allow_reboot=False)`, thereby not breaking the Liskov substitution principle.

> I'd argue a better api design for this `start(allow_reboot=...)` is a separate `start_and_allow_reboot` function which only exists on `QemuMachine`.

Nontheless IMO this would be a good improvement to the API. Not just because of the documentation issue, but also because in the most cases `allow_reboot` is probably a hard-coded `true` or `false` anyway.
