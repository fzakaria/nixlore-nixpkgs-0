From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: use config.nix.package
Date: Sun, 18 Jan 2026 01:45:53 +0000
Message-ID: <481114.r3674998455@nixpkgs.nixlore.dev>
In-Reply-To: <481114@nixpkgs.nixlore.dev>
References: <481114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481114#pullrequestreview-3674998455
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking through the previous PRs, there was apparently an attempt to bring back the `nativeBuildInputs` pattern in #207915:

> To summarize: this is because `nativeBuildInputs` always picks the `dev` output of a given derivation. This never ocurred for the other packages, as they either had a `bin` output that was specified, or had no `dev` output at all.
> 
> The exception to this is Nix, which has an `out` output with its binaries, and a `dev` output. So, when using `nativeBuildInputs`, `nix.dev` was referenced instead of `nix.out`, which the test VM's store doesn't contain.

`getBin` attempts to select the `bin` output if it exists, and if it doesn't (as is the case for Nix), it selects `out`, so this PR shouldn't cause that specific regression.

Haven't actually tested it myself, but the diff LGTM.

Reviewed-by: maevii <maevii@users.noreply.github.com>
