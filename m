From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test driver documentation regressed on machine type specific args
Date: Sat, 22 Aug 2026 17:27:57 +0000
Message-ID: <554658.c5381677044@nixpkgs.nixlore.dev>
In-Reply-To: <554658@nixpkgs.nixlore.dev>
References: <554658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554658#issuecomment-5381677044
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I think the only concern is different signatures in subclasses. Or am I missing signatures ssomewhere?

No, you're correct! Sorry for the confusion, I've edited my comment accordingly.

> To the actual problem: as long as we introduce optional arguments with reasonable default values, we don't violate the Liskov substitution principle

Inconsistent optional arguments do create a substitution problem when they are used, though. You're correct that what we currently do works, but I do stand by my point that it's surprising. I'd argue that the fact that our docs generation tool doesn't handle this cleanly out of the box (maybe there's a knob for it, sorry haven't checked yet) is arguably another sign this isn't idiomatic OOP.

I'd argue a better api design for this `start(allow_reboot=...)` is a separate `start_and_allow_reboot` function which only exists on `QemuMachine`.
