From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtpms
Date: Wed, 10 Jun 2026 05:31:52 +0000
Message-ID: <528643.c4666881282@nixpkgs.nixlore.dev>
In-Reply-To: <528643@nixpkgs.nixlore.dev>
References: <528643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528643#issuecomment-4666881282
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build it with your PR:
```nix
nixpkgs.overlays = [
  (final: prev: {
    libtpms = prev.libtpms.overrideAttrs (prev: {
      # https://github.com/NixOS/nixpkgs/issues/528643
      version = "0.10.2-pr588";
      src = final.fetchFromGitHub {
        owner = "stefanberger";
        repo = "libtpms";
        rev = "7c31c131a90b54adab12bda62b7a49bb2f1e0f31";
        hash = "sha256-peSW2Q8OJk1OTCRuWzKOCWYn3WdKVZReJxXkCsI26hg=";
      };
    });
  })
];
```

Due to `src/tpm2/AlgorithmTests.c` has been moved to `src/tpm2/TPMCmd/tpm/src/crypt/AlgorithmTests.c` in https://github.com/stefanberger/libtpms/commit/1425c9133d594868e0a8c94209f6ee811a8e72cd#diff-ebc0651499583f6add5f4f494b60b16641ff67b6b4c272bc3301217a29a89101, I can't just patch your PR's diff on the source of `0.10.2`.
```nix
patches = (prev.patches or [ ]) ++ [
  (final.fetchpatch2 {
    url = "https://github.com/stefanberger/libtpms/pull/588.patch";
    hash = "sha256-ki+d30CjdFYsm5fCqKMV4bbpSApEDPSGTZzBJDHX6no=";
  })
];
```
