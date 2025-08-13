From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora-ui-default: deprecate phases
Date: Wed, 13 Aug 2025 19:49:11 +0000
Message-ID: <433193.c3185418107@nixpkgs.nixlore.dev>
In-Reply-To: <433193@nixpkgs.nixlore.dev>
References: <433193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433193#issuecomment-3185418107
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @trueNAHO 

`buildPhase` is definitely  the preferred way. But it serves a different purpose: https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
So usually you want to use all phases (which are just shell scripts) available (especially the fixup-phase reduces space).
And all the other ones mostly never hurt.

Using the `buildCommand` is a completely different purpose, almost similar to `runCommand`.
`buildCommand` will only execute the script you define in it. No other phases/shell-scripts.

Same as `runCommand` which does not even have metadata...
