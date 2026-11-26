From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: when uaing a VPN vivaldi appears to require a build dependency on a font served by a site that blocks or limits VPNs
Date: Thu, 26 Nov 2026 20:11:24 +0000
Message-ID: <593420.c7202395704@nixpkgs.nixlore.dev>
In-Reply-To: <593420@nixpkgs.nixlore.dev>
References: <593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593420#issuecomment-7202395704
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It _is_ wrong-- archive.org isn't meant to handle the same kinds of loads as a package server, and it isn't expecting the sorts of weird build traffic you see either. It's a total whiff. The fonts either need to be packaged and served off of community architecture, refactored away, or replaced.

Normally they would be: Hydra would download it from the Internet Archive once, and anyone who wanted it thereafter could download it from Hydra's cache.

That's not happening here because Hydra doesn't cache anything that's (to first approximation) not open source, and these fonts are marked as being unfree.

I'm not at all sure we should have ever packaged these fonts from this source. I think using the Internet Archive for open source packages, where the Hydra cache will work, is okay if there aren't better alternatives, but this probably should have been a `requireFile` source rather than downloading it from a source that seemingly had no right to distribute it.
