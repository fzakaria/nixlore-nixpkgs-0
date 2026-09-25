From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-orc: fix build
Date: Fri, 25 Sep 2026 06:59:35 +0000
Message-ID: <563013.c5828292090@nixpkgs.nixlore.dev>
In-Reply-To: <563013@nixpkgs.nixlore.dev>
References: <563013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563013#issuecomment-5828292090
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For search-ability `arror-cpp` fails with the following error (probably from it's dependency on `apache-orc`):
```
arrow-cpp> -- Found ORC headers: /nix/store/8rrn0kwmivak5g1i0mq25sc2j8hhn06g-apache-orc-2.3.1/include
arrow-cpp> CMake Error at cmake_modules/ThirdpartyToolchain.cmake:310 (find_package):
arrow-cpp>   By not providing "FindAWSSDKAlt.cmake" in CMAKE_MODULE_PATH this project
arrow-cpp>   has asked CMake to find a package configuration file provided by
arrow-cpp>   "AWSSDKAlt", but CMake did not find one.
arrow-cpp>
arrow-cpp>   Could not find a package configuration file provided by "AWSSDKAlt"
arrow-cpp>   (requested version 1.11.0) with any of the following names:
arrow-cpp>
arrow-cpp>     AWSSDKAlt.cps
arrow-cpp>     awssdkalt.cps
arrow-cpp>     AWSSDKAltConfig.cmake
arrow-cpp>     awssdkalt-config.cmake
arrow-cpp>
arrow-cpp>   Add the installation prefix of "AWSSDKAlt" to CMAKE_PREFIX_PATH or set
arrow-cpp>   "AWSSDKAlt_DIR" to a directory containing one of the above files.  If
arrow-cpp>   "AWSSDKAlt" provides a separate development package or SDK, be sure it has
arrow-cpp>   been installed.
arrow-cpp> Call Stack (most recent call first):
arrow-cpp>   cmake_modules/ThirdpartyToolchain.cmake:4001 (resolve_dependency)
arrow-cpp>   CMakeLists.txt:529 (include)
```

Adding `protobuf.full` fixed that error here: https://github.com/NixOS/nixpkgs/commit/8c79562ded29e9dbee9345995df9586ac0f50e1d
