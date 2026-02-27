From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyhumps
Date: Fri, 27 Feb 2026 11:35:24 +0000
Message-ID: <494075.c3972457427@nixpkgs.nixlore.dev>
In-Reply-To: <494075@nixpkgs.nixlore.dev>
References: <494075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494075#issuecomment-3972457427
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, the overlay:
```nix
# Until: https://github.com/NixOS/nixpkgs/issues/494075
final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pfinal: pprev: {
      pyhumps = pprev.pyhumps.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (prev.fetchpatch {
            url = "https://github.com/nficano/humps/commit/f61bb34de152e0cc6904400c573bcf83cfdb67f9.patch";
            hash = "sha256-nLmRRxedpB/O4yVBMY0cqNraDUJ6j7kSBG4J8JKZrrE=";
          })
        ];
      });
    })
  ];
}
```
