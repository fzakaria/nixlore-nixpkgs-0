From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 10:29:19 +0000
Message-ID: <537279.r4607451293@nixpkgs.nixlore.dev>
In-Reply-To: <537279@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#pullrequestreview-4607451293
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice merge-worthy idea. Thanks for picking this up 👍 

PR in itself needs a bit more polishing:

On the placement, this is a contributing/policy guide concerning lib first.

Possible homes for this document: 
- doc/contributing/coding-conventions.chapter.md
- Adding new builtins to lib, must follow the lib contributing rules -> lib/README.md

The PR conflates a couple of things:

- Lib has two consumers: (A) in-tree in nixpkgs. (B) downstream users.
- The actual support matrix: Nixkgs, pkgs supports exactly the versions in `ci/supportedVersions.nix`. In practice more versions might work, but we do not guarantee it.
`tested  ≡  supported   ⊆   works-in-practice`. At least for the pkgs evaluation. The question is how does this cross-over to lib?  I'm certain lib needs to support more versions. A standalone lib is not gated by `minfeatures.nix` in any way therefore adding guards there is a no-op for standalone lib consumers. (I.e. via flake lib or the [nixpkgs-lib](https://github.com/nix-community/nixpkgs.lib) repo) 
- minfeatures.nix: is non-exhaustive list of known-bad conditions that apply to a toplevel-pkgs evaluation. If one fails, you only get an abort, when importing the pkgs toplevel directly.
- builtins.nixVersion is useless for feature detection past 2.18, because Lix pins it. This means the policy should state something like: probe the capability: `builtins ? warn`
Every future addition will be very likely a capability probe, right?

I think best way forward: split the concerns for pkgs and lib.

For example:

- pkgs: always call lib, disallow calling builtins. Might be worth adding a ci lint.
- lib: handle backwards compat. lib versions ⊃ ci/supportedVersions,nix and that must be as broad as possible.

The policy this PR leaves open: A new builtin gets added to only cpp-nix. But lix does not implement it and it cannot be polyfilled.

- How many *popular versions* need to implement it, before it may get added to lib?
- Or is cpp-nix the only authorative, every builtin there is allowed to be exposed?
