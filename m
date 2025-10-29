From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Wed, 29 Oct 2025 19:38:18 +0000
Message-ID: <456547.c3463530009@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3463530009
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably related to the recent LLVM upgrade.
> 
> ```
> unity-test> tests/test_unity_doubles.c:1079:5: error: implicit conversion when passing 'const void *' to parameter of type 'const UNITY_DOUBLE *' (aka 'const double *') is not permitted in C++ [-Werror,-Wimplicit-void-ptr-cast]
> unity-test>  1079 |     TEST_ASSERT_EACH_EQUAL_DOUBLE(1.0, p0, 1);
> unity-test>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ```

oh definitely

unity-test/cavalcade failures unrelated to this PR:
- https://hydra.nixos.org/job/nixpkgs/trunk/unity-test.aarch64-darwin
- https://hydra.nixos.org/build/310769595
- https://cache.nixos.org/log/g09sc9cfx1j36qq7x7izbv5f59c5yynx-unity-test-2.6.1.drv
- https://hydra.nixos.org/job/nixpkgs/trunk/cavalcade.aarch64-darwin
