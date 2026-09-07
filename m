From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Mon, 07 Sep 2026 15:37:28 +0000
Message-ID: <560590.c5572902002@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#issuecomment-5572902002
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for the reviews and extensive testing :) i'll admit i didn't anticipate that this would cause much breakage, and so i didn't test as much myself beforehand. sorry about that.

> Seems like tests also stopped being built in 0.8.0 because their `cmake_dependent_option(YAML_CPP_BUILD_TESTS ...)` requires `BUILD_TESTING` to be explicitly passed in as true, while we default to only passing `-DBUILD_TESTING:BOOL=OFF` when `!doCheck`. Could you also add `(lib.cmakeBool "YAML_CPP_BUILD_TESTS" finalAttrs.finalPackage.doCheck)` to `cmakeFlags`?

done, tests seem to be working. fwiw i did try to enable `YAML_USE_SYSTEM_GTEST` and use our gtest from nixpkgs, but it seems like gtest requires C++17 and yaml-cpp [pins C++11 if it's not explicitly defined](https://github.com/jbeder/yaml-cpp/blob/e5fe9f2cddbd1a9a8b423bbe40cca661aec6208a/CMakeLists.txt#L90-L94). it's a short part of the build, so this is probably not a problem.

> Edit: Seems like one of their tests has intentionally messy YAML that turns out to not actually be valid, so [yaml-cpp throws an error on that now](https://github.com/jbeder/yaml-cpp/commit/1f2b841949de53366508d44e59a6d5bbac562fa3).
> ...
> This is the messiest that I could get working. This'll need a report on the opencolorio repo…

i've added your fix to opencolorio, seems to build fine now. `blender` and `krita` are a bit too expensive for me to build on my machine, unfortunately. would you like to open an issue/pr with opencolorio to link to this, or would you prefer i did that? up to you, just wanted to give you the chance since you found the issue.
