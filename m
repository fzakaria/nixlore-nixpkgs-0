From: "glop102" <glop102@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Tue, 24 Nov 2026 15:30:34 +0000
Message-ID: <592304.c7136147401@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#issuecomment-7136147401
X-GitHub-Login: glop102
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Coming back to this today to address comments, and I have been trying to figure out how to remove the need to specify pkg-config in depsBuildBuild in addition to nativeBuildInputs. If they did not essentially cross-contaminate, I would not think much of it, but depsBuildBuild for pkg-config is picking up inputs from nativeBuildInputs since it is just generically searching for .pc files from the inputs of the right architecture. If we are having it pick things up from both sides of the inputs, why not just have the nativeBuildInputs hook be sufficient and then we also do not need to go clean up other rust packages to add this extra configure line?~~

~~Looks like the pkg-config intentionally changes its behavior (getHostRoleEnvHook) depending on where you include it...~~
Ah, finally understand the majority of pkg-config. I was under the wrong impression that PKG_CONFIG_FOR_BUILD was similar to LD_LIBRARY_PATH where it was a list of directories to search, but it is an executable that returns linker flags instead, and they are different built executables that search for different things and that is why they must be registered separately.
