From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix 'latest' where SDK level is not an int
Date: Wed, 17 Dec 2025 20:45:17 +0000
Message-ID: <470569.c3667087872@nixpkgs.nixlore.dev>
In-Reply-To: <470569@nixpkgs.nixlore.dev>
References: <470569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470569#issuecomment-3667087872
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here's what I've come up with:

#### Simplest fix

- The simplest fix is to simply remove the `lib.versions.major` and then remove some `coerceInt` calls that should not be there.

I'll have this in a PR in a few moments.

#### In-depth fix

The above fix works for `platformVersions`, but does not work with `minPlatformVersion` or `maxPlatformVersion` or `numLatestPlatformVersions`.

To fix that, I would like to rework some parts of androidenv, with the go-ahead from the maintainers, of course.

I would like `repo.json` to use arrays instead of objects (at least for platformVersions). This allows us to have a sequential sense of when platform versions were launched. This way, we could get the index of `maxPlatformVersion` in the array and then walk back `numLatestPlatformVersions`. The result would be `{ maxPlatformVersion = "36.1", numLatestPlatformVersion = 3 }` would install `android-36.1`, `android-36` and `android-35`.

*Further enhancements*
1. To make it easier to reason about what platform versions are being installed, I would like to remove `minPlatformVersion`, `maxPlatformVersion`, and `numLatestPlatformVersions`, and instead allow users to specify something like `platformVersions = [{ max = "24"; versions = 3; } { min = "34"; max = "35"; extras = "include"; }  "36.1"]`. This is not necessary for a fix, but it would allow users to specify multiple version ranges (and include versions such as `34x`, `35x` in those ranges).
