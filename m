From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Fri, 13 Mar 2026 19:05:34 +0000
Message-ID: <488364.c4057363854@nixpkgs.nixlore.dev>
In-Reply-To: <488364@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364#issuecomment-4057363854
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last piece that still can’t be updated automatically is the branding tarball.

In upstream’s flake, we derive it from the .branding file:

```nix
brandingTar = pkgs.fetchurl (
  let
    lockContent = builtins.readFile "${info.src}/.branding";
    lines = builtins.filter (s: s != [ ]) (builtins.split "\n" lockContent);
    url = builtins.elemAt lines 0;
    hash = builtins.elemAt lines 1;
  in
  {
    url = url;
    sha256 = hash;
  }
);
```

That approach is not allowed in nixpkgs because it relies on IFD.

I do plan to add branding support to the update script, but before doing that I want to sync with other upstream maintainers on what guarantees we have about the format and stability of the .branding file.
