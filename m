From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib: 2.1.6 -> 2.1.9; indi-3rdparty: 2.1.6.2 -> 2.1.9
Date: Sun, 11 Jan 2026 16:01:25 +0000
Message-ID: <472825.c3734889095@nixpkgs.nixlore.dev>
In-Reply-To: <472825@nixpkgs.nixlore.dev>
References: <472825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472825#issuecomment-3734889095
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the missing installcheck target is a actual problem, at least the install check seems to succeed regardless.
I found however that for the 5 failing packages seem to be related to this error:
>  indi> CMake Error at CMakeLists.txt:57 (FIX_MACOS_LIBRARIES):
> indi>   Unknown CMake command "FIX_MACOS_LIBRARIES".

It seems they did not test building the subdirectories independently like they do for their debian packages and we do for the nixpkgs. The macro is defined in the base CMakeLists.txt. I wonder if we need the macro though, from my understanding of the cmake macro it should not do anything by default and only report errors. In this case it should just work if we remove the calls. I pushed a change that removes these lines from the respective CMakeLists.txt.
