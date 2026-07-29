From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:14:56 +0000
Message-ID: <491344.rc3670062517@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670062517
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    pinGitDependency Nexus-Mods/node-7z b75def8d0d7d81a03f4526c52b8ada9a34a06479 ${builtins.elemAt gitDependencyTarballs 9}
> +    pinGitDependency Nexus-Mods/node-permissions 7c1b6f1d6437f2238be51316de823b0fbd63e4c0 ${builtins.elemAt gitDependencyTarballs 10}
> +    pinGitDependency TanninOne/rimraf 7b8b70d4e8783cd233fca3283cf1f930af4e39c2 ${builtins.elemAt gitDependencyTarballs 11}
> +    pinGitDependency Nexus-Mods/vdf-parser df279ff89cb480597544d3029e12f90cb8c79464 ${builtins.elemAt gitDependencyTarballs 12}
> +    pinGitDependency Nexus-Mods/node-turbowalk 3502f6ffc3f9eb55fe1c9c097b4e4772edce0c0f ${builtins.elemAt gitDependencyTarballs 13}
> +    pinGitDependency Nexus-Mods/vortex-parse-ini 2425af99d1cff2331ccf3aacfa892c314e99e18d ${builtins.elemAt gitDependencyTarballs 14}
> +    pinGitDependency Nexus-Mods/node-wholocks 28da3bcf312312e577d7c636799a59011998b4af ${builtins.elemAt gitDependencyTarballs 15}
> +    pinGitDependency Nexus-Mods/node-winapi-bindings faa92afe3320731e98abc15b3f5f19c60896d7c1 ${builtins.elemAt gitDependencyTarballs 16}

This is a prime candidate for using structuredAttrs's `NIX_ATTRS_JSON_FILE`, which can be read by jq, python, or anything else that understands json. I could imagine passing in `gitDependencyPins` as a derivation attr, which is itself an attrset of attrs. In the buildscript, that could be read as a JSON object of dependency spec objects.

```nix
# Nix drv-attr:
gitDependencyPins = {
  "Nexus-Mods/node-loot" = rec {
      name = "loot.tar.gz";
      rev = "7b6028fb2caeb3a2af6a0c3d68630c033cc01e8d";
      url = "https://codeload.github.com/Nexus-Mods/node-loot/tar.gz/${rev}";
      hash = "sha512-/bqsW+y5n7JJNUiclZpvIFxT4DWVa7PXnQLHpiWQZvQ4FB1zW1XbC8brJTh6SAebh9E8MyUEnst/jQZhJ1hwtA==";
    };
}
```
==>
```jsonc
// $NIX_ATTRS_JSON_FILE
{
  "gitDependencyPins": {
    "Nexus-Mods/node-loot": {
      "name": "loot.tar.gz",
      "rev": "7b6028fb2caeb3a2af6a0c3d68630c033cc01e8d",
      "url": "https://codeload.github.com/Nexus-Mods/node-loot/tar.gz/7b6028fb2caeb3a2af6a0c3d68630c033cc01e8d",
      "hash": "sha512-/bqsW+y5n7JJNUiclZpvIFxT4DWVa7PXnQLHpiWQZvQ4FB1zW1XbC8brJTh6SAebh9E8MyUEnst/jQZhJ1hwtA=="
    }
  }
}
```

That can then be re-used in nix to `mapAttrsToList (_: { name, url, hash, ...} fetchurl { inherit... })` and in the buildscript to iterate over the JSON and do the relevant patching.

---

There must be other ways to approach this too, but this felt like the closest DRY equivalent to what you already have.
