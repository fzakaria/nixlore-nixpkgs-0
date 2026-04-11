From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake: cleanup, enable strictDeps
Date: Sat, 11 Apr 2026 21:03:25 +0000
Message-ID: <509079.r4094235824@nixpkgs.nixlore.dev>
In-Reply-To: <509079@nixpkgs.nixlore.dev>
References: <509079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509079#pullrequestreview-4094235824
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but nixpkgs-vet raises this issue:

```
 building '/nix/store/bkib7qydh0vb289aqsnj85gdas3m4mdq-nixpkgs-vet.drv'...
- Because pkgs/by-name/gn/gnumake exists, the attribute `pkgs.gnumake` must be defined like

    gnumake = callPackage ./../../by-name/gn/gnumake/package.nix { /* ... */ };

  However, in this PR, it isn't defined that way. See the definition in pkgs/stdenv/linux/default.nix:873

    gnumake = super.gnumake.override { inBootstrap = false; };
 (NPV-104)
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
```
