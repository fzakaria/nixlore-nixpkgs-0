From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: warn when command exits but stdout stays open
Date: Mon, 22 Dec 2025 12:09:32 +0000
Message-ID: <471141.c3681817723@nixpkgs.nixlore.dev>
In-Reply-To: <471141@nixpkgs.nixlore.dev>
References: <471141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471141#issuecomment-3681817723
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any prior discussion to this problem / how wide-spread that is?

I've added https://github.com/NixOS/nixpkgs/issues/144875 to the description. Hardly any discussion, but also I don't know how anyone would even find that issue in the first place.

The hidden nature of the problem makes it so much worse, both for our ability to find info about the issue, and to even figure out that it happens in the first place.

I suspect we'd have more `&` detached processes in tests, and more elaborate tests if it wasn't for this problem.


> Am I getting it right that this is not really a timing problem, but wrong use of how `machine.execute`?

In a way, but the interface is "any bash statement" and it's not unreasonable to expect it to exit when the statement exits.



> uneasy by adding a giant pile of bash(!)

I understand, and tbh I felt uneasy writing it, but it has the benefit is portability. It works with any VM that can offer a >=4.something bash on serial. That includes other distributions and an initrd without any extra interpreters.
I have considered doing it in python, but this would somewhat reduce aforementioned portability, and in my experience doing process management in other languages isn't obviously simpler either.

I guess we could put this on ice until we enable those fancy use cases and implement this in a language like python and/or turn the backdoor into a more structured protocol and whatnot. I would love to see that happen, but it's not something I can just go ahead and make happen.

What I *have* done is write a test for the warning functionality, which will be helpful whenever we want to change the implementation.



> At the very least the behavior is documented in the manual

I never know when people read my writing, but I don't count on it. Thank you for reading.

I believe that unfortunately many people already feel like they're going the extra mile by even writing a test, and any setbacks are more likely to kill their motivation than make the read the docs; subconsciously a bridge too far for them.

So yeah, the reason why I make this trade-off (complexity -> visibility) is because I believe we're better off with a testing system that's easier to use, even at increased maintenance cost.
It's a long-term view where I believe the additional tests and additional *people who write tests* offset the complexity.
