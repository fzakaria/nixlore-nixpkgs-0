From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Thu, 29 Oct 2026 18:47:21 +0000
Message-ID: <523712.c6505462552@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-6505462552
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah currently meta.problems isn't very useful imo since the main thing you'd want to mark as being removed is dependencies. Currently Electron maintainers just [mis]use knownVulnerabilities as a way to notify leaf packages that the electron they are depending on will be dropped soon. meta.problems seems like a more ideal way of doing this, but currently cannot be used in this way. This is obviously very unexpected as maintainers keep asking why meta.problems is not used, and this issue must be pointed to.

Like we probably want to drop qt5 in the future. But the way meta.problems is currently designed it would require setting meta.problems on every leaf package that uses qt5, rather than just marking qt5 itself. That is just not a great plan. So having some way of specifying problems of dependencies should exist.
