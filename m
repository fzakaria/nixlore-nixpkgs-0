From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Sun, 10 May 2026 16:29:44 +0000
Message-ID: <517070.c4415775891@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4415775891
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lua versions can be thought of different platforms. 

Great. I think this makes the most sense for me.

The cmake/boost patches I mentioned are for patching the packages to support newer versions of the respective packages. For example, the most CMake 4 patches we do is to change the `cmake_minimum_required` designation in CMakeLists.txt to newer versions. It's actually an upstream issue per your reasoning and has nothing to do with nixpkgs. I can't believe we patched these many packages without a single (hidden) failure. Otherwise the CMake team won't make it a breaking change in the first place. The recent boost patches are better but they are still upstream issues.

The problem is much worse for python packages, looking at all these patches, dependency-loosening tricks and test-skips we do. Can anyone guarantee such patching won't backfire? Like lua there isn't a reliable way to test. I bet even the upstream maintainer don't know, unless after they change their dev environment to the newer version.

> It's not because luarocks can install the program that it works correctly. I dont have the expertise nor the time to check nor the responsibility to check a program works in conditions it's not supposed to work (yet) in the first place.

While I agree with your stance, for pragmatical reasons I think it's really broken everywhere in nixpkgs (and every major distro). Anyway since I'm a passerby here I shouldn't pass any unwanted maintenance burden to you. Thank you for your time in explaining to me and I will do what you suggested.
