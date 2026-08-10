From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Mon, 10 Aug 2026 12:59:54 +0000
Message-ID: <542722.c5240619315@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5240619315
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure where this info is coming from,
> 
> Local Nix expert who does this as her job.
> 
> > I'd rather patch a reference in source code that I can inspect after a fact, than writing a text file in an ad-hoc-defined format, that also needs to be present in the output, plus all the parser code
> 
> I'm not asking you to add parser code as it's merged upstream already, you only need to write the text file itself. I don't really understand this part, how is a `.txt` file any less inspectable after the fact than a `.py` file? The reason I added a parser is that this way you don't need to deal with Python indentation or escaping.

Well, considering the parsing code was created mostly for packaging *with Nix*, and I'm one of the two people maintaining this in nixpkgs, I would have appreciated to be asked for feedback before it becomes a fact.

I personally still don't think a custom text format is better than paths patched into the python source code itself. It introduces a new codepath on your side, it comes with its own potential for bugs (even if it's just potential for users misunderstanding how to read the parser / loader code to understand/debug what's going on...), all not necessary when just patching strings to absolute path in static source code - which happens quite frequently in other places in nixpkgs too, if the build system doesn't allow to set it directly via configure flags or discovers via pkg-config.

> > Is this just a "we need more recent code that's not yet in a tagged release",
> 
> Yes. The reference I gave lists a specific commit that must be present in a nextpnr ref that is being built.
> 
> > and is it possible to nudge upstream(s) to do a release?
> 
> I'm part of the upstream org but have no authority over nextpnr release engineering. Your nudge is as good as mine.

> In general, probably, but e.g. if the nextpnr `main` as of right now was tagged, then the problem would repeat with the soon-to-be-introduced requirement for nextpnr-ice40. This is part of why I ship YoWASP packages: when we need something fixed, we need it fixed _now_ and for _everyone_ because it is likely to be seriously breaking, and waiting for a release is unacceptable.

Potentially shipping more versions of nextpnr and other third-party packages in nixpkgs 'just' because they're required by glasgow is a big ask. I'm not comfortable maintaining this in addition to glasgow. Also, nixpkgs policy is to try to minimize the number of versions, and use "system dependencies" rather than "vendored ones".

> [...] we need it fixed _now_ and for _everyone_ [...]

nixpkgs (unstable channels) move slowly, even more slow if we talk about when things appear in a stable channel. So to get things "fixed _now_ and for _everyone_", it's the wrong distribution medium.

What about tagging releases in glasgow whenever something is working and properly released in third-party tools as well? I assume other distros would have the same issues / policies regarding "one version of a package" and "using untagged revs".

For bleeding-edge users who want to use the latest hardware/fixes, you could maintain a packaging expression downstream including vendored YoWASP tools (or a pinned nixpkgs with the patches applied on top, whatever makes more sense)?

---

> @flokli I've also discovered that the Nix package doesn't include optional dependencies (the `http` group, at least, I think `numpy` as well), could you add them please? It turns out to be quite difficult to inject them after the fact.

I'd like to first land this PR, considering it removes the custom `importlib-resources` override introduced for glasgow, and the existing codepath (without the text file parses) seemingly still working. Are you ok with this?
