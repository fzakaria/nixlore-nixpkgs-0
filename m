From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix 'latest' where SDK level is not an int
Date: Wed, 17 Dec 2025 19:13:41 +0000
Message-ID: <470569.c3666789589@nixpkgs.nixlore.dev>
In-Reply-To: <470569@nixpkgs.nixlore.dev>
References: <470569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470569#issuecomment-3666789589
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this PR!

I'm running into a problem: https://github.com/limwa/nix-registry/actions/runs/20294334429/job/58284781392. I need to use android-36 for this Flutter project, so I replaced `platformVersions = ["36"];` with `platformVersions = ["36.0"];`, but android-36.1 is still being installed. What would be the proper way to install android-36?

EDIT: looking at the androidenv code, it seems that `coerceIntVersion` selects the major version always, so using 36 or 36.0 will always map to 36... I'll make a PR to fix this!
