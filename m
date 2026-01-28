From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Wed, 28 Jan 2026 09:12:34 +0000
Message-ID: <484079.r3715462871@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#pullrequestreview-3715462871
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good, and the removal of readline as a dependency is valid.

Unfortunately it looks like 10.0.0 no longer builds on aarch64-darwin. aarch64-linux is fine, but when I try to build on aarch64-darwin I get the following during build:

```
       > -- Configuring SWI-Prolog-10.0.0
       > CMake Error at cmake/port/Darwin.cmake:78 (message):
       >   Invalid MACOSX_DEPENDENCIES_FROM: HomebrewOpt
       > Call Stack (most recent call first):
       >   cmake/Ports.cmake:7 (include)
       >   CMakeLists.txt:165 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
```

The build script appears to have changed for darwin in a way that breaks the build for nix on aarch64-darwin (and probably x86_64-darwin, but I do not have the hardware to check). I would like to investigate this before we upgrade.
