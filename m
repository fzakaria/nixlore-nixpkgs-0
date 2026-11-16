From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: add hailo8l support
Date: Mon, 16 Nov 2026 19:49:20 +0000
Message-ID: <588853.c6927321190@nixpkgs.nixlore.dev>
In-Reply-To: <588853@nixpkgs.nixlore.dev>
References: <588853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588853#issuecomment-6927321190
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were the issues I found:
- [x] CMake 3.5 support (we ship 4.4.4 right now)
- [x] spdlog unvendored fmt into `fmt` package (updated include paths)
- [x] cli11 fork for bash completion (disabled to not depend on old unmaintained fork from 2022)
- [ ] unvendored most, but not all dependencies
- [ ] C++ 17 support at the minimum
  - CXX_STANARD is set to 17 everywhere, but something still compiles with 14, failing in abseil
  - various code parts need to be updated for C++17 or abseil (probably introduced via protobuf) needs to be downgraded with an override

You need to dig through gcc compiler errors mostly at this point.
