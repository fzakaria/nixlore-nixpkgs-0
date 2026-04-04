From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin: dotnet-sdk 8.0.419 aborts in ICU during `dotnet --info` (breaks wrapped installCheck)
Date: Sat, 04 Apr 2026 01:01:29 +0000
Message-ID: <502224.c4185891102@nixpkgs.nixlore.dev>
In-Reply-To: <502224@nixpkgs.nixlore.dev>
References: <502224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502224#issuecomment-4185891102
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this when I upgraded to macOS 26.3.

I suspect the issue is that both our and the system’s ICU use unversioned C++ symbols, but the C++ parts of ICU are not ABI stable (macOS 26.4 appears to have upgraded Apple’s fork to ICU 78 while macOS 26.3 is based on ICU 76), so it crashes when the two libraries get mixed up.

I think I have a fix for that, but I need to test it first. It it works, I’ll open a PR.
