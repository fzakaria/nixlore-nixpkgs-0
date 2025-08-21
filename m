From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 22:01:33 +0000
Message-ID: <435633.c3212202215@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212202215
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though with that logic, is there a reason why V8 is not the default then?

So it's mostly around difficulty of getting the build to work. When I was first trying to get Envoy to build, WAMR was the easiest, and wasmtime was basically out of the question because of the difficulties getting the Rust toolchain into the build. Nowadays we need a Rust toolchain in the build anyway, so adding wasmtime support was mostly a case of continuing along the lines of fixing up the rules_rust support I'd already had to add.

To be honest at the time I was considering just disabling WASM support entirely, because it looked like a pain :) The envoy-bin derivation exists because updating the envoy derivation continues to be thorny, and will likely still be tricky until Bazel 8 (and probably still even then).

In general, though, I'd prefer to drag more Rust into the build than dragging more C/C++ in, so I'd prefer to avoid V8, but that's somewhat personal bias.

> This is a configurable option, but if a user changes it (say back to WAMR), does resulting build actually work?

For WAMR it should work, since WAMR is pretty lowdep, but you'll need to regenerate your own depsHash (as noted in the comment), since the dependencies that get pulled in are different and we don't currently generate a 'generic' depsball. Maybe we add a test for this, but in practice few people have changed this.

> I mainly believe that WAMR is probably a fine choice for Envoy since it is an edge computing thingy

I think that's somewhat use-case dependent. Envoy is really just yet-another-HTTP-proxy, so it is what you make of it :shrug:
