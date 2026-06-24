From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Wed, 24 Jun 2026 14:56:21 +0000
Message-ID: <534051.c4790593930@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4790593930
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merlin has jump to def using the ocaml-index tool, but that's not packaged here in nixpkgs. Here is what it should look like from an overlays repo: https://github.com/nix-ocaml/nix-overlays/blob/5348306c756519da85914209351266b7bfaaec41/ocaml/ocaml-index/default.nix#L10
> 
> You need to do `dune build @ocaml-index` in your project, and then try to do jump-to-def lsp using ocaml-lsp/merlin in your editor for it to work. Try something in stdlib or another installed dune project.

I'm a bit confused, I mentioned jump to def is broken for merlin for stdlib functions but everything else should work just fine.

And to get jump to def back, users would just need to add an overlay and set `dontStripOCamlReferences` on findlib

ocaml-index seems irrelevant here?
