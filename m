From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0 -> 1.0.1-preview.11
Date: Wed, 23 Sep 2026 20:56:16 +0000
Message-ID: <564589.c5802796489@nixpkgs.nixlore.dev>
In-Reply-To: <564589@nixpkgs.nixlore.dev>
References: <564589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564589#issuecomment-5802796489
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom bash code is finding all the connect binaries, which we already skip testing, and appending them to avoid building them at all. Since we're skipping, no need to build them. Your code seems intended to do so, but doesn't appear to save on actual memory use. How many cores are you running this on? That affects memory.

Linking of the release build seems to be less than 32GB on my test instance with 22 cores, so even with the bash code we're expecting an environment to be able to handle double the memory pressure just for checks (64GB on mine).

If you want simple, I'd propose we drop all this and set `doCheck = false`. Upstream should be running their own test suite, seemingly much cheaper than we do since they're on GHA. We do have a nixos test, and could expand if desired, that checks functionality of our package. Thoughts?
