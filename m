From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: updating Hackage is blocked
Date: Wed, 18 Feb 2026 11:38:25 +0000
Message-ID: <491740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491740
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `update-package-set.sh` needs to update the Hackage pin, before it updates Stackage. The `update-hackage.sh` scripts updates `pkgs/data/misc/hackage/pin.json` to the latest commit of https://github.com/commercialhaskell/all-cabal-hashes/tree/hackage. Unfortunately, the latter is stuck on a commit from February 10th. This means we won't get the latest hackage data from this repo, which in turns means we can't satisfy the requirements for the latest stackage bump:

```
hackage2nix: constraint hpc-codecov ==0.6.4.0 cannot be resolved in Hackage
```

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491740
