From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Tue, 13 Jan 2026 19:56:11 +0000
Message-ID: <479126.c3746284011@nixpkgs.nixlore.dev>
In-Reply-To: <479126@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#issuecomment-3746284011
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly are you asking?

Sorry, I thought that was only tested on nix.  I kept digging and found:

```
  parse = pkgs.lib.recurseIntoAttrs {
    latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
    lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };
  };
```

That's what I was missing.  I was just trying to find the place where we enforce that nixpkgs parses on Lix.
