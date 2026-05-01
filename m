From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.*: enable packages that build on aarch64-darwin
Date: Fri, 01 May 2026 16:32:10 +0000
Message-ID: <513246.c4360370978@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246#issuecomment-4360370978
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure the two haskellPackages.* commits are atomic, i.e. regenerate hackage-packages on each of them, not in a separate single commit afterwards.

Done and rebased, though now some packages don't build again because `openmpi` / `appstream` are broken. Guess it's fine since they'll be re-marked at the end of cycle if their non-haskell deps remain broken?

```
these 7 derivations will be built:
  /nix/store/6nwmcz20mswx47pmwidv2ndjzmy2gxn6-openmpi-5.0.10.drv
  /nix/store/033pngmjn5lp2rf0nrdf66gn4m17gn1w-mpi-hs-0.7.3.1.drv
  /nix/store/4krd8g4jq9y5crxavh4a8p1mhirskcmm-mpi-hs-binary-0.1.1.0.drv
  /nix/store/yf336zmjf946cna8s47w9mx5426ci602-mpi-hs-cereal-0.1.0.0.drv
  /nix/store/7jsh70f7mbs80f30pi4q4siaiw7j7g64-appstream-1.1.2.drv
  /nix/store/zzdkgnfwr4blymql4y6a898dbs1cdz6h-libadwaita-1.8.5.1.drv
  /nix/store/frhvkkm5ayw6prqchyginyp1ajyrbh39-gi-adwaita-1.0.8.drv
```
