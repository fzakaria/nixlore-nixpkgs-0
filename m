From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: add rocm support for machine-learning
Date: Fri, 06 Feb 2026 00:04:01 +0000
Message-ID: <484093.c3857064664@nixpkgs.nixlore.dev>
In-Reply-To: <484093@nixpkgs.nixlore.dev>
References: <484093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484093#issuecomment-3857064664
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No no, use the package `pkgsRocm.immich`, not `rocmPackages.immich`. It is a variant (I guess with rocm built in/prepackaged in it) so it wont appear as a separate package on search.nixos.org. It is confusing cuz very few people know about this.

I can't explain it well, cuz I dont underdtand it well. K900 had pointed me to this place: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/variants.nix

```nix
  # Full package set with rocm on cuda off
  # Mostly useful for asserting pkgs.pkgsRocm.torchWithRocm == pkgs.torchWithRocm and similar
  pkgsRocm = nixpkgsFun {
    config = super.config // {
      cudaSupport = false;
      rocmSupport = true;
    };
  };
```

For example, `blender-hip` no longer exists on nixpkgs, you instead have to replace it with `pkgsRocm.blender`. And whats worse is that this warning only appeared while trying to rebuild with `blender-hip`, the wiki isnt updated to let the users know to use the variant (which doesnt appear seperately), oof:/
