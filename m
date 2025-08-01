From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] vkquake: add `meta.license`
Date: Fri, 01 Aug 2025 15:12:40 +0000
Message-ID: <430142.r3079608778@nixpkgs.nixlore.dev>
In-Reply-To: <430142@nixpkgs.nixlore.dev>
References: <430142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430142#pullrequestreview-3079608778
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested on this pull request on NixOS 25.05, and everything seemed to work fine. I used this Nix expression in order to make sure that `vkquake.meta` was set correctly correctly:

```nix
let
  pkgs = import /path/to/nixpkgs {
    config.checkMeta = true;
  };
in
pkgs.mkShellNoCC {
  name = "shell-for-testing-vkquake";
  packages = [ pkgs.vkquake ];
}
```

I also ran `nixpkgs-review`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430142`
Commit: `9016830251e15dd71d621acd1e17e2b6e8615ee6`

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
