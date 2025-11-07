From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 07:51:20 +0000
Message-ID: <458867.c3501157633@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3501157633
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally I guess it should be 3.a but that is unlikely to be a reasonable goal short/mid term.

Agreed.

> 3.c does not seems adequate for the use cases we have within have nixpkgs, quickly looking at the list of packages using `CGO_ENABLED=0` some are relatively exposed/sensitive like `tailscale`, `traefik` or `authentik`.

The security added by PIE/ASLR for pure Go binaries is small (see for example [this comment by Ian Lance Taylor](https://groups.google.com/g/golang-nuts/c/cXhRsmNsMwo)). All of the three named projects publish themselves official, statically linked binaries that were build with CGO_ENABLED=0. 

> So I vote 3.b after the release. This way external consumers can still adjust their workflow if they need fully static binaries and we have the "safe" option by default within nixpkgs/NixOS.

The Go toolchain isn't only used within nixpkgs. This won't only affect those 200 packages that are in nixpkgs and set CGO_ENABLED = 0, but every downstream consumer of buildGoModule or the Go toolchain, for a fraction of that see https://github.com/search?q=%22CGO_ENABLED+%3D+0%22+lang%3Anix+&type=code 

Even if we would introduce such a breaking change that all those need to set buildmode=pie, that is a breaking change that would at least need a warning in buildGoModule _one release before_ the change takes effect.

---

And just to be clear, for me this is about not wanting that change _in the toolchain_ and _for pure Go binaries_. I totally agree it makes sense and we need it for CGO (ideally as part of the builder).
