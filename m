From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fluidsynth: 2.5.6 -> 2.6.3, modernize, enable tests
Date: Wed, 04 Nov 2026 23:50:09 +0000
Message-ID: <576152.r5777658097@nixpkgs.nixlore.dev>
In-Reply-To: <576152@nixpkgs.nixlore.dev>
References: <576152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576152#pullrequestreview-5777658097
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver 

The build failure doesn't appear to be related to the FluidSynth update itself. While testing this branch, the build graph fails in tzdata-2026e during the now.ck check:

zones America/Phoenix and America/Vancouver identical from now on
zones America/Mexico_City and America/Edmonton identical from now on
zones America/Jamaica and America/Winnipeg identical from now on
 
make: *** [Makefile:1006: now.ck] Error 1

This causes tzdata to fail and subsequently cascades into failures for jq, curl, python3, meson, libsndfile, and ultimately fluidsynth. It looks like a branch-wide tzdata-2026e regression or test failure rather than an issue with the FluidSynth package changes themselves.
