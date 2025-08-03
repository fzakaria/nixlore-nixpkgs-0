From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 6.2.6 -> 7.0.0
Date: Sun, 03 Aug 2025 11:29:17 +0000
Message-ID: <430594.c3148359023@nixpkgs.nixlore.dev>
In-Reply-To: <430594@nixpkgs.nixlore.dev>
References: <430594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430594#issuecomment-3148359023
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically for hashcat, i believe we can use the vendored `sse2neon.h` file, as it is only a header, without adding a nixpkgs dependency. It broke because the Makefile did not detect it was running on aarch64, this is fixed in https://github.com/NixOS/nixpkgs/pull/430494.

I might be misunderstanding something, but I originally did something similar to what you did here, to get sse2neon into hashcat before trying the linked fix, but the current build of hashcat 7.0.0 on nixpkgs master works fine on aarch64-darwin.
