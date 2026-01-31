From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Sat, 31 Jan 2026 06:40:20 +0000
Message-ID: <485208.rc2749119023@nixpkgs.nixlore.dev>
In-Reply-To: <485208.rc2748836903@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev> <485208.rc2748836903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#discussion_r2749119023
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix

These two line prevent cmake from using Accelerate on darwin platform. This is the consistent behavior as the previous suitesparse-5.3.

If you prefer using accelerate, we can leave an option useAccel if end user would like to link to Accelerate rather than openblas/mkl.
Maybe something like
```
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    "-DBLA_VENDOR=${if useAccel then "Apple" else "Generic"}"
  ];
```
