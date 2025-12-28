From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inspection-testing: mark broken in pkgsStatic
Date: Sun, 28 Dec 2025 09:13:18 +0000
Message-ID: <474609.c3694592653@nixpkgs.nixlore.dev>
In-Reply-To: <474609@nixpkgs.nixlore.dev>
References: <474609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474609#issuecomment-3694592653
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we have `enableExternalInterpreter` for the generic builder we _could_ use this in an override where we disable that, right?

No, it is only possible to inspect arguments insofar they have been given explicitly via the overriding interface. It is a shortcoming of `haskellPackages.mkDerivation` that the effective arguments aren't properly inspectable.

In any case what I wanted to avoid for now was another mechanism for disabling inspection-testing given we already have one, but I agree that this could probably be refactored to be cleaner.
