From: "Gonza-Heyu" <Gonza-Heyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Thu, 21 May 2026 18:51:41 +0000
Message-ID: <520396.c4511780568@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4511780568
X-GitHub-Login: Gonza-Heyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a C/C++ compiler in your $PATH? I can reproduce the "unknown" identifications (but not the SIGILL) if I don't have one in my PATH, but when I add GCC it succeeds for me.

I had a similar "Illegal instruction" issue after updating a flake in an old pc via `nixos-unstable` on a CPU lacking AVX support. Build failed by domino effect started by cmake 4.1.2 

- **my workaround:** Pinning `nixpkgs` back to an earlier commit (`b71c3965ae02e6788567965c91976020509a0710`) completely resolved the crash.

My guess is that the compiled binary includes AVX instructions.
