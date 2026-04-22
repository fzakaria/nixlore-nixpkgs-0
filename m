From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Wed, 22 Apr 2026 07:54:40 +0000
Message-ID: <511832.c4294506670@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-4294506670
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed `aboutcode-org/scancode-plugins` used for `extractcode-7z` has a `extractcode_7z_system_provided` "builtin" that should be superior to `extractcode_7z-linux`.
I did adjust it to have a nix path shortcircuit rather than looking at `/usr/whatever` paths from other distros first. That path can be easily substituted as part of our build.

Even with the change the tests still fail (I believe the same ones but I've not cross referenced)
For the filename differences I'm not massively bothered, if someone really has super weird filenames and needs them extracted the `p7zip` way they'll need to go back to `p7zip`.
There are 2 assertion errors and 2 typeerrors that I'd like to investigate a bit more but I'm also not against doing full review and maybe merging now.
The tests that are failing are still specific weird edge-cases and shouldn't impact most users.
The other matter is extractcode may not be used much as the pypi releases are very stale, the source in GH is a bit more up-to-date but still not super healthy. There's no nixpkgs maintainer listed and the packages aren't used by any other packages within nixpkgs other than `scancode-toolkit` which is from the same team.
Maybe extractcode sees wide use by nixpkgs dependents but it's very hard to say.
