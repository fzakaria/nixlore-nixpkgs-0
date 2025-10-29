From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Wed, 29 Oct 2025 18:45:37 +0000
Message-ID: <456547.c3463226656@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3463226656
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beets` builds fine, but I can't build `cavalcade` because `unity-test` fails, but that doesn't depend on `gst-python` (I don't think?) and isn't cauesd by this PR (I don't think)? Probably related to the recent LLVM upgrade.

```
unity-test> tests/test_unity_doubles.c:1079:5: error: implicit conversion when passing 'const void *' to parameter of type 'const UNITY_DOUBLE *' (aka 'const double *') is not permitted in C++ [-Werror,-Wimplicit-void-ptr-cast]
unity-test>  1079 |     TEST_ASSERT_EACH_EQUAL_DOUBLE(1.0, p0, 1);
unity-test>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
