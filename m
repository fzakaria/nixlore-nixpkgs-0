From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Sat, 15 Aug 2026 04:34:41 +0000
Message-ID: <474177.c5300548895@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-5300548895
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fliiiix good question — I checked the sources: **10.1.4 still requires PCRE1** (`find_package(PCRE REQUIRED)` + `cmake/FindPCRE.cmake` are still there alongside PCRE2). PCRE1 is only purged in the **10.2.x** line (no `FindPCRE.cmake`; only `pkg_check_modules(PCRE2 REQUIRED IMPORTED_TARGET libpcre2-8)` remains). There's no stable 10.2.0 yet — only `10.2.0-rc0`/`-rc1`.

So I've **prepared this PR against 10.2.0-rc1** to be PCRE1-free and make the eventual bump trivial — not expecting it to merge as an RC. The plan is to re-pin to stable **10.2.0** with a quick version + hash update once it's released, and merge then. `ldd result/bin/traffic_server` confirms it now links only `libpcre2-8.so.0`, no `libpcre.so.1`.
