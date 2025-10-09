From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 06:40:01 +0000
Message-ID: <450177.c3384341820@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177#issuecomment-3384341820
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please be aware of the recommendations offered in #445447 (especially point 3 at the top, further explained in @LordGrimmauld’s [comment](https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679)).

Thanks for the pointers, @panchoh!

taskwarrior2 isn't updated anymore (the current stable is 3.x), so I think cmakeFlag is OK.

BTW, I looked at making a patch/substituteInPlace, but it seems I have to _add_ a new line somewhere in CMakeLists.txt with `set(CMAKE_POLICY_VERSION_MINIMUM 3.5)`[1], which means it isn't guaranteed to fail on the next update (even though 2.x isn't receiving any more updates), since it isn't changing an existing line..

[1] I first tried changing `cmake_minimum_required (VERSION 3.0)` to `cmake_minimum_required (VERSION 3.5)` in top of CMakeLists.txt with substituteInPlace, but that had no effect.
