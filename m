From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 19:59:36 +0000
Message-ID: <433141.c3180837569@nixpkgs.nixlore.dev>
In-Reply-To: <433141@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141#issuecomment-3180837569
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add these to get a clean build on Darwin:
```sh
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
    # Rendering mismatch due to platform differences
    "test_ace"
    "test_all_1"
    "test_all_2"
  ];

  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
    # Segfault when calling `swt`
    "tests/test_swt.py"
  ];
```
