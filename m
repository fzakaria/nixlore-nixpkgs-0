From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open62541: 1.4.22 -> 1.5.10, open62541pp: mark broken
Date: Wed, 16 Sep 2026 09:59:53 +0000
Message-ID: <561440.c5695625626@nixpkgs.nixlore.dev>
In-Reply-To: <561440@nixpkgs.nixlore.dev>
References: <561440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561440#issuecomment-5695625626
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1_4 package counts as a new package, which has different vet rules applied to it, at least, according to the log:

```
- Attribute `pkgs.open62541_1_4` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/by-name/op/open62541/1_4.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `pkgs.open62541_1_4` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/op/open62541/1_4.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
error: Cannot build '/nix/store/73wzfjykhw5xkh7ag3i8pvwj67nf5ipg-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m98pfhxv3x6bg389mc5d7j3zgxl2f800-nixpkgs-vet
       Last 7 log lines:
       > - Attribute `pkgs.open62541_1_4` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/by-name/op/open62541/1_4.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
       > - Attribute `pkgs.open62541_1_4` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/op/open62541/1_4.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
       For full logs, run:
         nix log /nix/store/73wzfjykhw5xkh7ag3i8pvwj67nf5ipg-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
```

So to fix it, I guess you need to add those new attributes to the package.
