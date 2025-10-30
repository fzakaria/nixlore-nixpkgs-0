From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Thu, 30 Oct 2025 05:39:30 +0000
Message-ID: <456905.c3466205767@nixpkgs.nixlore.dev>
In-Reply-To: <456905@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905#issuecomment-3466205767
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but preventing propagation or shrinking closures by retrieving a specific output should be done by getting that specific output, not by failing to find it and using the `out` output, causing dev dependencies not to be brought in to the build environment by an implementation quirk of mkDerivation relying on getDev (I could have sworn it was written as `pkg.dev or pkg` at some point, which didn’t have this issue).

That’s also only with respect to build closures — outputs installed by default are a whole other thing.

See https://github.com/ConnorBaker/cuda-packages/blob/main/pkgs/development/cuda-modules/doc/digressions/dependencies-and-outputs.md#stdenvmkderivation-prefers-the-dev-output

(I forgot I wrote up/complained about a bunch of stuff earlier, I should probably document it somewhere)
