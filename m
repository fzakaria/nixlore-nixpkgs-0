From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll: Tries to construct mini_magick with too many arguments
Date: Mon, 24 Nov 2025 23:22:23 +0000
Message-ID: <464647.c3573133089@nixpkgs.nixlore.dev>
In-Reply-To: <464647@nixpkgs.nixlore.dev>
References: <464647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464647#issuecomment-3573133089
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all makes me think that there needs to be a more trivial way for misc. consumers of Nixpkgs to own their own `gemset.nix` more trivially. Without IFD, obviously. Setting up a bundler+bundix project is kinda awkward for trivial uses.

This is *probably* a situation where the `engmark.gitlab.io` repo should own its own `gemset.nix`, so it is not forced to wait on Nixpkgs for any updates needed, and is also not made to update unexpectedly.

(This also applies to my own previous out-of-tree breakage. FWIW.)

The `ruby.withPackages` package should mainly concern itself with simpler ad-hoc ephemeral environments. It might also benefit from not exposing the transitive dependencies, and only what is specified. To prevent people from accidentally using misc. leaf dependencies. Though this is material for a whole issue and discussion outside the scope of this issue.
