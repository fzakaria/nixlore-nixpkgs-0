From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catch2_3: 3.8.1 -> 3.9.1
Date: Thu, 04 Sep 2025 20:43:08 +0000
Message-ID: <435366.c3255581683@nixpkgs.nixlore.dev>
In-Reply-To: <435366@nixpkgs.nixlore.dev>
References: <435366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435366#issuecomment-3255581683
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 4b43c35610412b944d76997068a2bf3200539c1a `catch2_3: 3.8.1 -> 3.9.1` this might have broken `spdlog` testsuite in `staging` as:

```
$ nix build --no-link github:NixOS/nixpkgs/staging#spdlog -L
...
spdlog> /build/source/tests/test_cfg.cpp:172: FAILED:
spdlog> due to a fatal error condition:
spdlog>   SIGSEGV - Segmentation violation signal
spdlog>
spdlog> ===============================================================================
spdlog> test cases: 14 | 13 passed | 1 failed
spdlog> assertions: 36 | 35 passed | 1 failed
spdlog>
spdlog>
spdlog>
spdlog> 0% tests passed, 1 tests failed out of 1
```
