From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 04 Sep 2026 21:13:52 +0000
Message-ID: <544033.c5546519286@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5546519286
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I found out that PCRE2 should not be in any of the binary RPATHs. Not even the `julia_server` binary. CMake passes Julia's private `${julia}/lib/julia` directory via `-Wl,-rpath`, which adds an unwanted PCRE in RPATH. My previous fix was to add the correct PCRE2 to RPATH.

`-rpath-link` (unlike `-rpath`) does not embed anything into the ELF `DT_RUNPATH` or `DT_RPATH` headers. It also takes precedence over the problematic automatically detected `-rpath` from julia path before. So with this trick, PCRE2 is not present in any of the binary RUNPATHs (checked it myself with `patchelf --print-rpath`).
