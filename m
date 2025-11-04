From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Tue, 04 Nov 2025 07:52:57 +0000
Message-ID: <456953.c3484358939@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3484358939
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah that's the cause. To me this is working as expected, but it might not be ok. Is it a common practice to rely on go binaries built with nixpkgs go being entirely self contained like this?
> 
> yes, golang is one of the languages who can really work as a statically compiled binary out of the box, it should not fall back to "include all libs but still depend on the dynamic linker - which is not required"

Yes it is, and we definitely need to fix this. It is really common in Go to disable CGO. We should also have this fixed for the upcoming release.

> We could turn it off just when CGO is off, would need a tweak to how this is set up right now since it's applied via patch. Would that be the best option for getting mitigation in most cases without breaking people relying on standalone binaries?

I think we could give that a try. But I also think solutions via toolchain patch are generally not preferable and I'd much prefer this to be only part of the builder, as limits the impact of such change and makes it more foreseeable.
