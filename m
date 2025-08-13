From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Wed, 13 Aug 2025 15:30:07 +0000
Message-ID: <433122.c3184400717@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3184400717
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it expected that `NIX_CFLAGS_COMPILE` and the like have higher precedence (come after) the flags specified by the build system, so there should be no need for each build system’s setup hook to consider the value of `separateDebugInfo`?

Yes.  They're appended, so they're expected to override any flags given my the build system.

> Additionally, does not changing the build type rely on an assumption that build systems only change flags passed to the compiler and linker? As an example, do we assume that changing the build type won’t change the contents or structure of the installed result (e.g., different directories or locations, extra files being included, etc.)?

No, we make no assumption about build systems, because we go behind the back of the build system entirely. It can't change the installed locations (unless it checks the objects after they're produced to see if they have debug info, which would be very odd), because we don't tell it anything that would give it the information to do that.
