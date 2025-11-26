From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aggdraw
Date: Wed, 26 Nov 2025 10:53:38 +0000
Message-ID: <464244.c3580759040@nixpkgs.nixlore.dev>
In-Reply-To: <464244@nixpkgs.nixlore.dev>
References: <464244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464244#issuecomment-3580759040
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An overlay bandaid for now:

```nix
final: prev: {
  hydrus = prev.hydrus.overrideAttrs (oldAttrs: {
    doCheck = false;
    doInstallCheck = false;
    propagatedBuildInputs = builtins.filter (
      dep: dep != final.python3Packages.psd-tools
    ) oldAttrs.propagatedBuildInputs;
  });
}
```
