From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Sun, 30 Aug 2026 07:59:07 +0000
Message-ID: <551916.rc3888818709@nixpkgs.nixlore.dev>
In-Reply-To: <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3888818709
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -3,18 +3,21 @@
> [...]
> -  # Can be overridden to alter the display name in steam
> -  # This could be useful if multiple versions should be installed together
> -  steamDisplayName ? "GE-Proton",
> +  steamDisplayName ? null,
>  }:
> +assert
> +  (steamDisplayName != null)
> +  -> throw "The `steamDisplayName` interface has been changed to an attribute, which is overridable using `overrideAttrs`.";

I personally prefer this syntax. It reads better IMO (assert that steamDisplayName remains unset, otherwise throw). I also added a prefix to the assertion to notify users about which packages triggered this. Traces can be hard to read sometimes ^^

```suggestion
assert
  steamDisplayName == null
  || throw "proton-ge-bin: The `steamDisplayName` interface has been changed to an attribute, which is overridable using `overrideAttrs`.";
```
