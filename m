From: "averms" <averms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: wrapper exports alsa-lib on LD_LIBRARY_PATH to every child process, breaking programs built against an older glibc
Date: Fri, 23 Oct 2026 04:28:20 +0000
Message-ID: <576136.c6357388187@nixpkgs.nixlore.dev>
In-Reply-To: <576136@nixpkgs.nixlore.dev>
References: <576136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576136#issuecomment-6357388187
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem is NixOS 26.05 chromium loads its own glibc (2.42) and then loads libasound.so.2 from unstable's alsa-lib, which needs `GLIBC_2.43`. libasound gets bound to the libm.so.6 that's already loaded from glibc 2.42, and the version check fails. Even without the version error, libasound pulls in librt.so.1 from its glibc which puts 2 glibcs in the same process and will cause a crash sooner or later.

> Haven't had the time to read the rest, but FYI glibc compatibility works precisely the opposite way.

So the reason "any program linked against an older glibc that loads libasound then fails to start" is that those programs will load their version of glibc first and then load asound.

I can repro this. I've also encountered the double glibc crashes.
