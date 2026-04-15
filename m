From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrconv: init at 4.6
Date: Wed, 15 Apr 2026 15:10:21 +0000
Message-ID: <510258.c4253222382@nixpkgs.nixlore.dev>
In-Reply-To: <510258@nixpkgs.nixlore.dev>
References: <510258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510258#issuecomment-4253222382
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is failing nixpkgs-vet on:
```
Attribute `pkgs.jfr-converter` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/by-name/jf/jfr-converter/package.nix.
       >  (NPV-164)
       > - Attribute `pkgs.jfr-converter` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/jf/jfr-converter/package.nix.
       >  (NPV-166)
```
see #509970 and https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps :)
