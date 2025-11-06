From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng: drop ocaml <=4.08
Date: Thu, 06 Nov 2025 10:19:19 +0000
Message-ID: <427222.c3496384567@nixpkgs.nixlore.dev>
In-Reply-To: <427222@nixpkgs.nixlore.dev>
References: <427222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427222#issuecomment-3496384567
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nice to keep at least 4.14. The 5.0 version correspond to the switch to the multi-core runtime. This switch was expected to cause various issues that would take time to resolve. The intent of the OCaml compiler team was to maintain both 4.14 and 5.X, quoting the [5.0 release announcement](https://discuss.ocaml.org/t/ocaml-5-0-0-is-out/10974):

> During the maturing period for OCaml 5, the OCaml 4.14 branch will be maintained by backporting bug fixes from the OCaml 5 branch at regular intervals. The next release on the OCaml 4.14 branch, OCaml 4.14.1, should soon follow this release.

I am not sure if this is still the current policy (cc @octachron who can probably answer this), but I think there still exists some projects that were not able to migrate fully to OCaml 5 because of various issues.

I am too new to Nix to measure the maintenance burden and to give my opinion on the tradeoff between keeping 4.14 and lowering maintenance burden.

Thinking more about this, I also think we should not duplicate the work of judging what is supported by the community and simply replicate what is done by the OCaml community. Recently there was some work on archiving some compilers/packages in the opam repository, and 4.08 became the lower bound for supported compilers, see https://discuss.ocaml.org/t/opam-repository-archival-phase-2-ocaml-4-08-is-the-lower-bound/ ; thus I'd say we should mimic this. By chance, the current PR was doing exactly this so I would say the current state is fine but we should not remove more versions.
