From: "oknyshuk" <oknyshuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intell-media-sdk: build error
Date: Sun, 10 Aug 2025 20:58:46 +0000
Message-ID: <432403.c3172887277@nixpkgs.nixlore.dev>
In-Reply-To: <432403@nixpkgs.nixlore.dev>
References: <432403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432403#issuecomment-3172887277
X-GitHub-Login: oknyshuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that Google Test 1.17.0 requires C++17 or later, but the Intel Media SDK project doesn't explicitly set a C++ standard, so it defaults to an older standard that's incompatible with the newer GTest version.

Since this package is end-of-life *and* has known security vulnerabilities - disabling the tests is the most pragmatic solution.
