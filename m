From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Wed, 13 Aug 2025 15:22:33 +0000
Message-ID: <433122.c3184374303@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3184374303
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about this. IIUC, debug info is enabled via `-ggdb` in `NIX_CFLAGS_COMPILE` in the `separate-debug-info.sh` setup hook. This means it's set independently of build systems. I also don't find any precedent for something like this - a build system's hook toggling this value.

FWIW I would generally like to move away from `NIX_CFLAGS_COMPILE` and compiler wrapper hacks in favour of integrating properly with build systems, as a long‐term thing. I know @alyssais feels similarly. We use it too much unnecessarily just because it’s convenient. I think there is a viable path to eliminating compiler wrappers entirely for LLVM (probably with some upstream work on the compiler drivers). So in general I am in favour of anything that replaces sneaky flag overrides from underneath build systems with just telling them what we want. That’s not always easy though, and of course just doing one tweak for CMake doesn’t fix other build systems.

> Is it expected that `NIX_CFLAGS_COMPILE` and the like have higher precedence (come after) the flags specified by the build system, so there should be no need for each build system’s setup hook to consider the value of `separateDebugInfo`?

You can use `NIX_DEBUG` to see the order the flags go in. I believe `NIX_CFLAGS_COMPILE` comes after every command‐line flag, and `NIX_CFLAGS_COMPILE_BEFORE` comes… well, before.

> Additionally, does not changing the build type rely on an assumption that build systems only change flags passed to the compiler and linker? As an example, do we assume that changing the build type won’t change the contents or structure of the installed result (e.g., different directories or locations, extra files being included, etc.)?

I think some CMake builds do in fact condition on this kind of thing. (I don’t know whether it’s evil for them to do so or not.) So this change might be good in general. I am not sure; I am not a CMake expert and it frankly scares me a bit. I am not sure how many CMake experts we have to hand, though…

Is there a specific motivator for this change? I don’t oppose it, just trying to figure out if we gain an obvious immediate benefit from this.
