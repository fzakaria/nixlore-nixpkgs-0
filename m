From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Wed, 13 Aug 2025 15:01:17 +0000
Message-ID: <433122.c3184291961@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3184291961
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to check (unless you happen to know) the order in which flags are passed to the compiler (through cc-wrapper).

Is it expected that `NIX_CFLAGS_COMPILE` and the like have higher precedence (come after) the flags specified by the build system, so there should be no need for each build system’s setup hook to consider the value of `separateDebugInfo`?

For my own education, if that’s not the case, for example because the build system’s compilation arguments have higher priority or because they pass flags which are unaccounted for (perhaps linker flags which strip debug information?), would a change like this be necessary?

Additionally, does not changing the build type rely on an assumption that build systems only change flags passed to the compiler and linker? As an example, do we assume that changing the build type won’t change the contents or structure of the installed result (e.g., different directories or locations, extra files being included, etc.)?
