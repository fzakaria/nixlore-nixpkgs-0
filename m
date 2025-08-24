From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klee: 3.1 -> 3.1-unstable-2025-07-11, bump to LLVM 18
Date: Sun, 24 Aug 2025 17:02:08 +0000
Message-ID: <435927.c3218239725@nixpkgs.nixlore.dev>
In-Reply-To: <435927@nixpkgs.nixlore.dev>
References: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927#issuecomment-3218239725
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a little hesitant to establish a precedent of in‐tree Nixpkgs expressions exposing functionality for removed versions of dependencies; I figure that anyone adventurous enough to get a removed LLVM building out‐of‐tree can `overrideAttrs` their way to or copy‐paste the KLEE expression too. The test failures differ across LLVM versions, too, so making this package version‐generic would involve building it for all of 17, 18, 19, 20, and soon 21.

How do you feel about including the disabled tests so that the package will build and run, but marking it as `broken` for now to signal to users that it’s not in a state upstream considers to be supported? Adventurous users can check the package and see that they can bypass it to get a partially‐functioning KLEE to play around with, even more adventurous users can pass it a removed LLVM version and `overrideAttrs` their way to a fully‐functional one, but casual users won’t be misled by any issues with the configuration until upstream fixes the issues. I’ve pushed that along with an explanatory comment, if you think it’s a good idea.
