From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 08:02:37 +0000
Message-ID: <458867.c3501185220@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3501185220
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

first, thanks for trying to make this change! I think initiatives like this are generally very beneficial to the nixpkgs ecosystem. We stumbled upon this patch (i.e. #458867), and #442965 at work today, and I wanted to write down my two cents on the matter.

> It's a shame none of the go maintainers caught this on that PR; it would have been nice to know earlier.

First, I think that changes on compiler toolchains like #442965 should _definitely_ require someone from the actual maintenance team to review this. If no one does this after a while, as on your PR, it's probably good to ping them, or ask someone who did already review that PR (thanks @philiptaron et al. for doing so!) to ping the relevant people.

To the technical side of that patch: Patches to compiler toolchains should be a _last resort_ to fix critical issues where no other feasible solution can be thought of. Why not change this in `buildGoModule`, by defaulting to `buildmode=pie`?
The maintenance burden of compiler patches is large, and for packages that already require a lot of work on major updates, this worsens the situation for maintainers.

I personally think we should revert #442965. Not because the intiative is wrong, but because the route taken to address this is more complicated than it'd needed to be.

Now, for the philosophical question on whether building pure Go packages with PIE makes sense at all; As you've mentioned, Go currently doesn't have a way [to build `-static-pie` binaries](https://github.com/golang/go/issues/26492). Your idea to upstream this is ambitious, but may be a rather long endeavour after all. Since PIE is of [very limited security benefit](https://groups.google.com/g/golang-nuts/c/cXhRsmNsMwo?pli=1) for pure Go binaries, I'm personally leaning towards taking the advantage of really-static binaries over that currently. Packages who do `unsafe` code and consider this a relevant security risk should probably enable `buildmode=pie` in Nixpkgs instead, so I wouldn't even vouch for making `builmode=pie` default behaviour, since it's -as shown here- breaking.
