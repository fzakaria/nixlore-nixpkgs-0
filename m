From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Wed, 24 Jun 2026 17:16:59 +0000
Message-ID: <503256.c4791861293@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4791861293
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like your -j2 is passing to ctest (that causes 2 tests at a time) 

Here is what i would do 

configure the build with  `-DSKIP_BUILD_TESTS=ON` then after building run the tests with 

`QT_QPA_PLATFORM=offscreen ctest -j1 --test-dir  "build/src/unittests" --output-on-failure`

just be sure to point the test-dir to the correct build path 

Or otherwise remove the `-j` and just let ninja do its thing.
