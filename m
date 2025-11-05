From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 05 Nov 2025 17:48:46 +0000
Message-ID: <454333.c3492567046@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3492567046
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunate but understandable. Having meta hard dependent on src is imho a no-go, for various reasons described elsewhere. On the other hand, _some_ kind of SBOM is needed if we want Nix(OS) to be taken seriously by certain businesses. For me PURL is just _a_ way to achieve SBOM, not necessarily the _only_ way.

While I support having PURL as (imho) the most reasonable choice, I think the real issue is having a SBOM in some form at least, and soon :tm: 

For starters, I'd be happy with just `pname+version` available, just to bootstrap the thing (and create, for example, an osquery table for nix packages). PURL can be the next step - as it will apparently require more testing and possibly workarounds around some nixpkgs hacks.

On the other hand, having hacks in nixpkgs is... unfortunate on its own so perhaps fight at both fronts? Work towards PURL in some reasonable form and at the same time make package maintainers fix their hacks or make them PURL-compatible. This could be done in long(is) term, let's say warnings about hacks in 26.05 and remove (still) affected packages in 26.11.

I'm pretty sure there's no way for this to land in 25.11 in any form.
