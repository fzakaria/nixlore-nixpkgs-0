From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Thu, 28 Aug 2025 17:59:41 +0000
Message-ID: <437567.c3234439063@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3234439063
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree this is a bit dirty, but if it actually works it might be quite nice. In fact now I am fantasizing about converting the .doc output and .bin outputs of all haskellPackages into separate derivations. 😆

This is definitely one of those things that works 100% exactly as it should (provides an "output" for linking `.man` as needed, exposes a top-level attribute for caching via hydra), but it's going through an attribute that nobody would ever have thought to use. I'm okay with this getting merged, but now I kind of wonder if maybe there could be a change to `mkDerivation` to allow `outputs` to work exactly like this, but without needing to use `passthru`.
