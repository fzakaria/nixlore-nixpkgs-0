From: "vivax3794" <vivax3794@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 21:32:36 +0000
Message-ID: <443183.c3367272773@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3367272773
X-GitHub-Login: vivax3794
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could we just `overrideAttrs` on packages that need it and patch ones that don't? That seems like the best solution to me, as we don't have multiple versions in the tree, and are only overriding it at specific places. Especially if versions are only used once or twice in-tree.
> 
> In tree, [we avoid `overrideAttrs`](https://github.com/NixOS/nixpkgs/pull/421201).
> 
> I do want to see a case that needs a specific version and understand why that is. I've seen the assertions above in the thread, but I don't really understand them. An example would help.

The issue isnt that projects dont work with newer versions, the issue that theres two packages at play, `wasm-bindgen-cli` and `wasm-bindgen` and for a project to build their versions need to match.
Tbh I haven't looked at how nixpkgs handles cargo dependencies, and whether its easy to just bump all of them at once or not.
