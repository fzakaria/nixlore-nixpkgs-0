From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: espeak-ng
Date: Wed, 24 Sep 2025 21:32:03 +0000
Message-ID: <445853.c3330782871@nixpkgs.nixlore.dev>
In-Reply-To: <445853@nixpkgs.nixlore.dev>
References: <445853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445853#issuecomment-3330782871
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build the package on a system that has binfmt enabled and it builds. Reinforcing the idea that something in the build system has changed that the ` /build/source/build/src/espeak-ng` is now being run as part of the build. Tests or similar

[edit] - Looking at the CMake file, https://github.com/espeak-ng/espeak-ng/blob/master/CMakeLists.txt#L28, it looks like it needs to build both the native and cross compiled versions, if I am reading that correctly?
