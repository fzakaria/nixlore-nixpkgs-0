From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Sat, 20 Dec 2025 20:18:43 +0000
Message-ID: <472228.rc2637313920@nixpkgs.nixlore.dev>
In-Reply-To: <472228.patch.3d6720791282@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev> <472228.patch.3d6720791282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#discussion_r2637313920
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -19,15 +19,16 @@
> [...]
> -  src = fetchurl {
> -    name = "occt-${commit}.tar.gz";
> -    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
> -    hash = "sha256-AGMZqTLLjXbzJFW/RSTsohAGV8sMxlUmdU/Y2oOzkk8=";
> +  src = fetchFromGitHub {
> +    owner = "Open-Cascade-SAS";
> +    repo = "OCCT";
> +    tag = finalAttrs.commit;

```suggestion
    tag = "V${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";;
```
do we still need the finalAttrs.commit attribute
