From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 16 Sep 2025 16:43:54 +0000
Message-ID: <440410.c3299565183@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3299565183
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, it also impacts https://github.com/NixOS/nixpkgs/pull/440774; I would like to be able to focus the validation there on the versions that are meant to be supported by the version policy (plus 9.4 due to its regrettable current necessity), reduce the amount of patching that is necessary, and rebase it only once to the final set of versions it will apply to.

AFAICT, this drop only affects the Darwin bootstrap path, and it’s easy to verify that the final bootstrap results should be identical, as I did in https://github.com/NixOS/nixpkgs/pull/440271, so I don’t see a reason it should be risky in any way unless there is a mismatch. (I have not done this verification, but I assume @wolfgangwalther could.)

The 25.11 schedule hasn’t posted yet, but I’d expect the freeze to be in around a month’s time. I would really rather finish my work here off sooner rather than later, though. Isn’t the purpose of having a policy to clearly communicate what versions users can expect to be kept so that it’s clear what removals are permissible rather than having to guess at user impact? The downstream impact here is limited to “different bootstrap results” (easily verifiable) and “someone was intending ot actively use GHC 9.6.3 with Nixpkgs 25.11” (the policy makes it clear that such users should expect it to be due for removal).

It’s still not clear to me whether you just have a preference to hold off or whether you consider your concern a hard blocker. If it’s the latter, it’d be helpful to know how long you think we should wait for, so I can set a calendar reminder to come back to this GHC work. I thought it would be best to get the LLVM backend fixed sooner rather than later, though, given the importance ascribed to it in previous discussions.
