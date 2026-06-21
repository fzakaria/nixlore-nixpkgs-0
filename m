From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtommath: expose mp_set_double on darwin
Date: Sun, 21 Jun 2026 00:13:10 +0000
Message-ID: <533430.c4760389538@nixpkgs.nixlore.dev>
In-Reply-To: <533430@nixpkgs.nixlore.dev>
References: <533430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533430#issuecomment-4760389538
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps? I'm just not sure if it's a great idea, the C code in question relies on a given platform using IEEE 754 floats (it's using a union to reinterpret the bits or something) and while I know it works on macOS it might not on other platforms. 

Also on Linux, GCC sets the required macro so the stdenv on Linux compiles the library with this symbol without needing the patch IIRC.

Additionally adding the patch on Linux would trigger more rebuilds, whereas only libtommath and libtomcrypt would have to be built currently. 

But I'm not tied to the idea so if you want me to make the patch unconditional I can.
