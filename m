From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Fri, 19 Sep 2025 02:31:41 +0000
Message-ID: <443954.c3310295473@nixpkgs.nixlore.dev>
In-Reply-To: <443954@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954#issuecomment-3310295473
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least in the case of the package I maintain (`maptool`), I don't think this is an improvement. The interface that the package should expose to the world is ‘which JRE should I use?’, not ‘which `temurin-bin-21` should I use?’ The choices about versions made here are point-in-time decisions made based on an incomplete trial-and-error process, and users should be free to experiment with different choices in the future to see if the situation improves. Making the implementation name and version number part of the package interface discourages this.

An alternative would be to have something like this, to retain that interface:
```nix
{
  temurin-bin-11,
  jdk ? temurin-bin-11,
}
# From here, only use the `jdk` variable, never use `temurin-bin-11`.
```
How does this sound?
