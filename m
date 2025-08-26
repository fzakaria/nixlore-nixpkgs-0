From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Tue, 26 Aug 2025 20:09:38 +0000
Message-ID: <429810.c3225583128@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3225583128
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * **Haskell packages by name**: A possible next step would be to convert hackage-packages.nix similarly to the top-level `/by-name`. We should evaluate this.

See discussion on https://github.com/NixOS/cabal2nix/issues/518. I do think that adding even 7k files to Nixpkgs is seriously going to impact performance of certain git operations.



> * an explicit handover

👍

> * **stackage-nightly**

I think it's worth a try. I think a MWP would be relatively easy to implement, just generate a `stackage-nightly.yaml` with `extra-packages` constraints, generate a base overlay for the matching GHC version. It's hard to tell whether there would be additional pains and how useful it would be. The latter probably depends on whether this will actually motivate Nixpkgs or upstream maintainers to fix bounds issues in *leaf packages* which is kind of the biggest pain point now.



> * Removed packages

Probably overdue change.
