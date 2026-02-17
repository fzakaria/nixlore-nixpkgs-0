From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Tue, 17 Feb 2026 15:18:01 +0000
Message-ID: <467929.rc2817591314@nixpkgs.nixlore.dev>
In-Reply-To: <467929.patch.81d43b573e26@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev> <467929.patch.81d43b573e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#discussion_r2817591314
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiru/package.nix b/pkgs/by-name/sh/shiru/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    owner = "RockinChaos";
> +    repo = "shiru";
> +    tag = "v${version}";
> +    hash = "sha256-URNTgdvUR4q5Wh9TnvJ+Bbx1ggIDupDQX+HFRWHkspM=";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
in
stdenv.mkDerivation (finalAttrs: {
  pname = "shiru";
  version = "6.5.0";

  src = fetchFromGitHub {
    owner = "RockinChaos";
    repo = "shiru";
    tag = "v${finalAttrs.version}";
    hash = "sha256-URNTgdvUR4q5Wh9TnvJ+Bbx1ggIDupDQX+HFRWHkspM=";
  };
```
