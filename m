From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 09:37:54 +0000
Message-ID: <458867.c3501518925@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3501518925
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it should be opt-in. It is harder to spot the packages that might benefit from it than having downstream consumers disabling the flag if they need it for their use cases.

I don't have a super-strong opinion on this. I personally think the benefit of static binaries outweighs the security gains (that only the obscure and exotic packages will profit from) here. But if people see this differently, I'm also not opposed to making it the default, especially to align with the other distributions' packaging structures here. Either way, this default should then be implemented in `buildGoModule` instead of the compiler.

> That being said for the upcoming release this PR feels like a good middle ground. We can still discuss how we should handle the CGO_ENABLED=0 package after the release. WDYT?

It's a hotfix, but I don't see reverting https://github.com/NixOS/nixpkgs/pull/442965 being much more work either. In any case, we should get rid of the toolchain patches sooner or later imo, which is why I'd prefer a revert.
