From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: Fix build failure
Date: Wed, 29 Jul 2026 14:33:52 +0000
Message-ID: <547098.c5119190889@nixpkgs.nixlore.dev>
In-Reply-To: <547098@nixpkgs.nixlore.dev>
References: <547098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547098#issuecomment-5119190889
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, this test perform random sampling of some random function.

While it is deterministic across build run somehow, it isn't across python version, which lead me to think it may depend on some inner working of the Python RNG, and may thus become an error again next time Python change some internals (or the number of test change, the order of test change, the way the RNG is seeded differ, ot a number of possibilities that should really not be depended upon by a test, even if deterministic in the Nix sense).

That said... I could make a quick fix for master, and then make a second one on staging that is not conditional in case the stars gets unlucky again.

In about 30 minutes.
