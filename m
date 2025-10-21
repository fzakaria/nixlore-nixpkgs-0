From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Tue, 21 Oct 2025 21:15:25 +0000
Message-ID: <453264.rc2449721738@nixpkgs.nixlore.dev>
In-Reply-To: <453264.patch.64fbca78da7d@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.patch.64fbca78da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2449721738
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  gcc15Stdenv,

I'd rather use `stdenv` here and change the stdenv passed to the derivation in `pkgs/top-level/all-packages.nix`. You'll see most hypr* packages there along the lines of

```nix
  hyprcursor = callPackage ../by-name/hy/hyprcursor/package.nix {
    stdenv = gcc15Stdenv;
  };
```
