From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.18 -> 0.12.1
Date: Sat, 08 Aug 2026 04:58:52 +0000
Message-ID: <550339.r4888137712@nixpkgs.nixlore.dev>
In-Reply-To: <550339@nixpkgs.nixlore.dev>
References: <550339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550339#pullrequestreview-4888137712
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR. The update slipped through the cracks as the update bot didn't open one.

This said, when updating a package, changing the version is not enough since we also need to regenerate the hashes, both for the source and the fetched dependencies (pnpmDeps, cargoHash, ...). If we don't, the old hashes could still be used on your machine and you wouldn't notice, but building the new version would fail for others.

To do this, you need to set each one as an empty string and build the package. Nix then will give you the correct hash. Example:

```nix
  cargoHash = "";
```

```shellSession
$ nix-build -A readest
# ...
error: hash mismatch in fixed-output derivation '/nix/store/0083l2rcn0kqs2w5vfzvf903yf47lq9i-readest-0.11.20-vendor-staging.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-yQ2d3ntGYx5T4nheksW1UOfe999vCiuyiytBN+zE3mE=
# ...
```

I've already done this locally and suggested the changed hashes in my review comments, below, so please modify those hashes.
