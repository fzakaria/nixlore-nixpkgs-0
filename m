From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.54.0 -> 2.55.0
Date: Fri, 10 Jul 2026 19:17:56 +0000
Message-ID: <537119.c4938727562@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119#issuecomment-4938727562
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state: here's minimal Nix packaging code for git:

```nix
{
  stdenv,
  fetchurl,
  autoconf,
  gettext,
  zlib-ng,
  perl,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "git";
  version = "2.55.0";

  src = fetchurl {
    url = "https://www.kernel.org/pub/software/scm/git/git-${finalAttrs.version}.tar.xz";
    hash = "sha256-RX/bBNyHKOAH1GiGleaRLm9oByeSDypAvxHqzBdQU1c=";
  };

  enableParallelBuilding = true;
  enableParallelInstalling = true;

  buildInputs = [
    autoconf
    gettext
    zlib-ng
  ];

  makeFlags = [
    "NO_RUST=YesPlease"
    "ZLIB_NG=YesPlease"
    "PERL_PATH=${perl}/bin/perl"
  ];

  doCheck = true;
  checkPhase = ''
    runHook preCheck
    ( cd t && ./t0450-*.sh )
    exit 42
    runHook postCheck
  '';
})
```

If I run this, it fails thanks to the `exit 42` in the test phase, but it runs the test and the test output is as expected.

If, however, I add a similar `doCheck`/`checkPhase` block to the Nixpkgs definition of gitMinimal, the test output ends with a bunch of what looks like mangled diff output. That's the TAP output that's causing the test script to fail.  Getting the checks to run at all with a modified gitMinimal also requires adding `export GIT_TEST_CHAIN_LINT=0` before calling the test script for some reason.

So next step is going to be working out what the relevant difference is between the minimal packaging code I've written above and the current Nixpkgs packaging code that's causing the test script to produce the extra output.
