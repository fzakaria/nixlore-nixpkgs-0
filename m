From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: apply patches for CVE-2025-15279, CVE-2025-15275 and CVE-2025-15269
Date: Sun, 11 Jan 2026 17:07:00 +0000
Message-ID: <478695.c3735062793@nixpkgs.nixlore.dev>
In-Reply-To: <478695@nixpkgs.nixlore.dev>
References: <478695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478695#issuecomment-3735062793
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to put some context on these FontForge CVEs.

FontForge's [security policy](https://github.com/fontforge/fontforge/wiki/Community-guidelines#D1) explicitly states the application "should not, ever receive untrusted input." As a desktop font editor without network interfaces or elevated privileges, the project considers sandboxing untrusted input to be the user's responsibility rather than a development priority. Maintainer @skef [noted](https://github.com/fontforge/fontforge/issues/5706#issuecomment-2779553029):

> "FontForge is riddled with potential security problems and the project is generally speaking not interested in security reports."

This isn't a case of neglectful maintainers. The project welcomes PRs that fix issues but not standalone "vulnerability reports".

These CVEs came about because a security researcher who goes by "volticks" from the Zero Day Initiative filed 12 vulnerability reports on [SourceForge](https://sourceforge.net/p/fontforge/patches/32/), which wasn't actively monitored by maintainers. After the 120-day disclosure window expired without response, ZDI published them as 0-day advisories on December 29, 2025.

The patches in this PR come from contributor [@ahmetfurkankavraz](https://github.com/ahmetfurkankavraz) who created fixes for the 3 CVEs where reproducer files were available:

- [#5720](https://github.com/fontforge/fontforge/pull/5720) - CVE-2025-15279 (BMP heap overflow)
- [#5721](https://github.com/fontforge/fontforge/pull/5721) - CVE-2025-15275 (SFD heap overflow)
- [#5722](https://github.com/fontforge/fontforge/pull/5722) - CVE-2025-15269 (SFD use-after-free)

The remaining 9 CVEs lack patches. @ahmetfurkankavraz [noted](https://github.com/fontforge/fontforge/issues/5706#issuecomment-2782553498) they could only find reproducers for 4 of the 12 reported issues.
