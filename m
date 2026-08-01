From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 01 Aug 2026 03:43:38 +0000
Message-ID: <545650.c5149637261@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5149637261
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBJC_DISABLE_INITIALIZE_FORK_SAFETY link is a good pointer. Setting it fixes the problem. It is indeed applied by upstream in `./src/bin/sage-env` that is recommended for sourcing:
 https://github.com/sagemath/sage/blob/09472ff530d280d0c9f44fdc5a9c3e856ed95b37/src/bin/sage-env#L280

Sourcing `./src/bin/sage-env` fixes this particular problem. This is the fix that makes the targeted ext_rep.py pass for me:
https://github.com/NixOS/nixpkgs/pull/547958

I do wonder if the scope for the fix is too big as it will pull all the other things from upstream sage-env besides `OBJC_DISABLE_INITIALIZE_FORK_SAFETY`; if this is an issue we can try a more targeted fix.

I was trying to understand why the nix build loses the upstream `OBJC_DISABLE_INITIALIZE_FORK_SAFETY` flag. Possibly this is the sequence of events:

- sage-env.nix generates a specialized sage-env for the purposes of the nix distro
- sage-with-env.nix first executs `cp -r src/bin "$out/bin"` that copies upstream sage-env, but then clobbers it with the specialized version by executing `cp -f '${sage-env}/sage-env' "$out/bin/sage-env"`
- sage-test.nix executes `makeWrapper "${sage-with-env}/bin/sage" "$out/bin/sage"` but the sage-env alongside this sage does not have OBJC_DISABLE_INITIALIZE_FORK_SAFETY anymore.
