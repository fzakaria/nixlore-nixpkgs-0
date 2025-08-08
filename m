From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Fri, 08 Aug 2025 04:55:41 +0000
Message-ID: <427676.rc2261932494@nixpkgs.nixlore.dev>
In-Reply-To: <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev> <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#discussion_r2261932494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      hash = "sha256-/zujkmctMdJUm3d7Rjjeic8QrvWSlEAUhjFgouBXeNw=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://cdn-updates.orbstack.dev/amd64/OrbStack_v1.11.3_19358_amd64.dmg";
> +      hash = "sha256-oLOTKekDU880p9DtzcR/muwzPuFA3vu789aEYNFbcx8=";
> +    };
> +  };
> +in

Don't hardcode the version.  Try something like this:

```nix
let
  inherit (stdenvNoCC.hostPlatform) system;
  version = "1.11.3";
  sources = {
    aarch64-darwin = fetchurl {
      url = "https://cdn-updates.orbstack.dev/arm64/OrbStack_v${version}_19358_arm64.dmg";
      hash = "sha256-/zujkmctMdJUm3d7Rjjeic8QrvWSlEAUhjFgouBXeNw=";
    };
    x86_64-darwin = fetchurl {
      url = "https://cdn-updates.orbstack.dev/amd64/OrbStack_v${version}_19358_amd64.dmg";
      hash = "sha256-oLOTKekDU880p9DtzcR/muwzPuFA3vu789aEYNFbcx8=";
    };
  };
in
```
