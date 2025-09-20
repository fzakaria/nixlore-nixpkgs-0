From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Sat, 20 Sep 2025 12:57:11 +0000
Message-ID: <437567.r3249035128@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#pullrequestreview-3249035128
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The other question is, of course, whether this is “enough” to justify splitting up a package into multiple parts.

It meets my personal criteria for doing so.

I'd like to see something like this pattern propagate through the tree, possibly with helper support, as building documentation is a huge reason why the build closures of some packages are as large as they are.

> I'm okay with this getting merged, but now I kind of wonder if maybe there could be a change to `mkDerivation` to allow outputs to work exactly like this, but without needing to use `passthru`.

We (nixpkgs) can do whatever we'd like to `mkDerivation` within the bounds of Nix, but `outputs` is part of Nix's [derivation-creation machinery](https://github.com/NixOS/nix/blob/d8d1fb0e3495daee285b9796384f76cde32de08b/doc/manual/source/store/derivation/index.md). That means our hands are tied to using `passthru` or similar attributes which are [stripped from the call](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L801-L813) to `derivation`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
