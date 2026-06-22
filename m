From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Mon, 22 Jun 2026 13:27:29 +0000
Message-ID: <534051.c4768792239@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4768792239
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its probably not really helpful to split ocaml compiler and stdlib.

Because in the downstream packages, all the references are from the cmt/cmti files and all the actual build artifacts like cmx/cmxa/etc, they reference stdlib by module name (e.g. `Stdlib__*` https://github.com/search?q=repo%3Aocaml%2Focaml+%22Stdlib__%22&type=code)

I assume your closure size is smaller is because of you removed those cmt/cmti files whereas I'm preserving the files but just stripping the store path references to ocaml closure

> I'm now working on adding another output dev in buildDunePackage, to achieve more granularity and retain the data for people who need that.

I like this idea, but do note that there are a few packages that does not use dune, there's topkg, oasis (should be dropped soon^{TM}), and the ones directly built with stdenv.

Also, if we are only targeting dune for now, can we guarantee that cmt/cmti files are generated for all packages so that multi output with `dev` wont fail? Afaik cmt/cmti files are still useful even after we remove the store path reference because it still can be used for type annotation on hover for lsp (? I'm not exactly sure on this, but it seems like they are typed ASTs with docs and more) so removing them might not be the best idea, we need more maintainers to chime in on this
