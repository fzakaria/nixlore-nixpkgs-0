From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleur: init at 0.0.7
Date: Tue, 12 May 2026 12:34:13 +0000
Message-ID: <518042.rc3226395965@nixpkgs.nixlore.dev>
In-Reply-To: <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
References: <518042@nixpkgs.nixlore.dev> <518042.patch.5dfaead13cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518042#discussion_r3226395965
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "bleur";
> +  version = "0.0.7";
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://git.oss.uzinfocom.uz/bleur/bleur/archive/v${finalAttrs.version}.tar.gz";
> +    hash = "sha256-xbdAFdy/r34dyXX5B2iHjLWJaDx0Taj+hHW3Nw8g+TQ=";
> +  };

```suggestion
  src = fetchgit {
    url = "https://git.oss.uzinfocom.uz/bleur/bleur.git";
    rev = "v${finalAttrs.version}";
    hash = "sha256-bFpOvnC2MILr3b+KdVOAvDGmEZM8LDlwGd04csk2l18=";
  };
```
consider using `fetchgit` to fetch git sources
