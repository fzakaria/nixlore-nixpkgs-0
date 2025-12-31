From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Wed, 31 Dec 2025 11:30:00 +0000
Message-ID: <463627.c3702024462@nixpkgs.nixlore.dev>
In-Reply-To: <463627@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#issuecomment-3702024462
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got the package to start compiling, but hit a new error with the
```
src/main.c:140:12: error: use of undeclared identifier 'SIGWINCH'
  140 |     signal(SIGWINCH, sigwinch_handler);
      |            ^~~~~~~~
1 error generated.
```

Can you try with this?
```nix
  env.NIX_CFLAGS_COMPILE =
    "-Wno-error"
    # otherwise does not find SIGWINCH
    + lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
```
