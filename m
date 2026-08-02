From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Sun, 02 Aug 2026 17:09:07 +0000
Message-ID: <458502.r4839281568@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#pullrequestreview-4839281568
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

TL;DR: Thanks ❤️ . But esp. to make the code easier to review later on, I think it can further be improved & simplified simultaneously by extracting the full ASCII table to the top.

Thanks for your work. I found your PR because I was nearly starting implementing a `escapePythonString` function myself. I like your deduction about which characters need to be escaped. (And it was interesting to see that Python does not care about having the lower non-printable ASCII characters in its byte strings 👀.)

But, it took me a really long time understand what you are doing in your code & especially why you need the `all-bytes-except-null.bin` file, because the comment there was not helpful to me. And I assume this is these are the reason why this PR is not merged yet.

Now I got it: You actually need the file to produce a mapping of each byte represented as string into its corresponding integer / ASCII ordinal. And this mapping cannot be represented in Nix natively (as e.g. `charToInt` with [`ascii-table.nix`](https://github.com/NixOS/nixpkgs/blob/1a84b4731d53ca5c47984427017bbc5bfb9cf395/lib/ascii-table.nix) does) because Nix has no `\x01` construct like Python does.

Further the code was hard to read, ironically a little bit because of the long deduction comment, but also because IMO the definition of `byteToStringItemTable` combines two concerns: using `all-bytes-except-null.bin` to map each char/byte to its integer value & then to map each byte to its correctly escaped Python variant.

And separating those concerns does not only make the code more readable IMO, but also reveals the possibility of extending said `charToInt` to support the full range of all bytes (except `^@` of course). (For kind of backwards compatibility, I would suggest to not extend `charToInt` but to introduce a new sister function, just in case some caller relies on `charToInt` failing on non-printable characters.)

That is why I suggest you to further adapt your changes to further simplify and to extract the full ASCII table to the top & optionally adding a `byteToInt` sister function using this full table.

Also, because I did not want to just suggest changes you would then need to apply & debug, I implemented my suggestion in https://github.com/Zocker1999NET/nixpkgs/commit/262e25d08d4c0e5e5b43946a41e9a6603c45d6a1 & verified that `nix-build lib/tests/python` does not only pass but actually evaluate to the exactly same test.

And just as a side note, while it is not technically required, I think I would prefer also escaping all chars with ASCII <= 32 for increasing the readability of the produced Python byte string, for making reading the produced Python code, in case it needs to be debugged, a little bit easier. (See https://github.com/Zocker1999NET/nixpkgs/commit/ed6348757c1f15130288f1de7225bab1a34c4177)

(Feel free to amend my commits into your PR. I hereby allow you to reuse my changes provided in either https://github.com/Zocker1999NET/nixpkgs/commit/262e25d08d4c0e5e5b43946a41e9a6603c45d6a1 & https://github.com/Zocker1999NET/nixpkgs/commit/ed6348757c1f15130288f1de7225bab1a34c4177, or combined, without any kind of attribution.)
