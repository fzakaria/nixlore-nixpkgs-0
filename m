From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Sun, 26 Jul 2026 15:34:29 +0000
Message-ID: <542722.c5084154998@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5084154998
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure where this info is coming from, 

Local Nix expert who does this as her job.

> I'd rather patch a reference in source code that I can inspect after a fact, than writing a text file in an ad-hoc-defined format, that also needs to be present in the output, plus all the parser code

I'm not asking you to add parser code as it's merged upstream already, you only need to write the text file itself. I don't really understand this part, how is a `.txt` file any less inspectable after the fact than a `.py` file? The reason I added a parser is that this way you don't need to deal with Python indentation or escaping.

> Is this just a "we need more recent code that's not yet in a tagged release",

Yes. The reference I gave lists a specific commit that must be present in a nextpnr ref that is being built.

> and is it possible to nudge upstream(s) to do a release?

I'm part of the upstream org but have no authority over nextpnr release engineering. Your nudge is as good as mine.

In general, probably, but e.g. if the nextpnr `main` as of right now was tagged, then the problem would repeat with the soon-to-be-introduced requirement for nextpnr-ice40. This is part of why I ship YoWASP packages: when we need something fixed, we need it fixed *now* and for *everyone* because it is likely to be seriously breaking, and waiting for a release is unacceptable.
