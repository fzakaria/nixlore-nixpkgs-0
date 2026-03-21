From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: propagate libxcursor
Date: Sat, 21 Mar 2026 04:48:50 +0000
Message-ID: <501661.rc2969083437@nixpkgs.nixlore.dev>
In-Reply-To: <501661.patch.fea8551aa01c@nixpkgs.nixlore.dev>
References: <501661@nixpkgs.nixlore.dev> <501661.patch.fea8551aa01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501661#discussion_r2969083437
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -167,7 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libxfixes
>      libxrender

```suggestion
    libxrender
  ]
  ++ lib.optionals (lib.versionOlder finalAttrs.version "9.6.0" && stdenv.hostPlatform.isLinux) [
    libxcursor
  ]
```

Avoid massive rebuild, we can clean up this in treewide vtk: 9.5.2 -> 9.6.0
