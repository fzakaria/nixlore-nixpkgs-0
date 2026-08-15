From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devin-desktop: Runtime segfault when launching the `devin` extension (x86_64-linux)
Date: Sat, 15 Aug 2026 16:31:34 +0000
Message-ID: <541912.c5303169428@nixpkgs.nixlore.dev>
In-Reply-To: <541912@nixpkgs.nixlore.dev>
References: <541912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541912#issuecomment-5303169428
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per `devin` support:
> I did reproduce this crash, and believe I have a preliminary root cause; the bundled devin binary is a statically-linked position-independent executable. When nixpkgs' fixup phase runs `patchelf --set-rpath` on it, the rewrite corrupts the binary's self-relocation bootstrap, causing an immediate SIGSEGV at startup.
>
> Thanks for maintaining the package — let us know if we can help validate the fixed derivation.
