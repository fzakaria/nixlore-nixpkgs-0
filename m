From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyplutosdr: fix build for cmake 4
Date: Thu, 09 Oct 2025 14:24:05 +0000
Message-ID: <450312.c3386131179@nixpkgs.nixlore.dev>
In-Reply-To: <450312@nixpkgs.nixlore.dev>
References: <450312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450312#issuecomment-3386131179
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice clean fix using fetchpatch from the upstream PR! However, the build fails because the dependency `libad9361` also has CMake 4 compatibility issues:
```
CMake Error at CMakeLists.txt:13 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.
```
You'll need to fix `libad9361` as well for this to build successfully.
