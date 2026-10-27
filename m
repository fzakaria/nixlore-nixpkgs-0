From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceDirectDependencies: try rewriting with more effort
Date: Tue, 27 Oct 2026 16:36:28 +0000
Message-ID: <579409.r5670823439@nixpkgs.nixlore.dev>
In-Reply-To: <579409@nixpkgs.nixlore.dev>
References: <579409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579409#pullrequestreview-5670823439
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm. Made a test package:
```nix
{
  lib,
  fetchFromGitHub,
  elinks,
  brotli,
  replaceDependencies,
}:
let
  brotliFixed = brotli.overrideAttrs (
    finalAttrs: old: {
      version = "1.2.1";
      src = fetchFromGitHub {
        owner = "google";
        repo = "brotli";
        tag = "v${finalAttrs.version}";
        hash = "sha256-llY72cYffDv0ugsH0p89xIPEbElV4L8u7U/Fe8hT3gI=";
      };
    }
  );
in
replaceDependencies {
  drv = elinks;
  replacements = [
    {
      oldDependency = brotli.lib;
      newDependency = brotliFixed.lib;
    }
    {
      oldDependency = brotli.out;
      newDependency = brotliFixed.out;
    }
  ];
}
```

Before:
```
❯ nix path-info --recursive result/ | rg brotli
/nix/store/jd06db3hy6x84afdr63rsm16hz1cvpj8-brotli-1.2.1-lib
/nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib
```
Meaning that ref scanning found that 1.2.0 was still needed.


After:
```
❯ nix path-info --recursive result/ | rg brotli
/nix/store/jd06db3hy6x84afdr63rsm16hz1cvpj8-brotli-1.2.1-lib
```

(and the binary works)

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
