From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Tue, 23 Sep 2025 18:16:24 +0000
Message-ID: <441982.rc2373113101@nixpkgs.nixlore.dev>
In-Reply-To: <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2373113101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      hash = "sha256-KUF5LBTAF8syr9OQhmNg+SAEvjjrwkI2qFhhkILR5Es=";
> +    };
> +  };
> +  sources = lib.mapAttrs (
> +    system:
> +    { arch, hash }:
> +    fetchurl {
> +      url = "https://cdn-updates.orbstack.dev/${arch}/OrbStack_v${version'}_${arch}.dmg";

```suggestion
      url = "https://cdn-updates.orbstack.dev/${arch}/OrbStack_v${lib.replaceString "-" "_" version}_${arch}.dmg";
```
