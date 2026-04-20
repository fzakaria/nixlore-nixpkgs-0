From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macshot: init at 4.0.4
Date: Mon, 20 Apr 2026 11:38:53 +0000
Message-ID: <506894.rc3110325267@nixpkgs.nixlore.dev>
In-Reply-To: <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
References: <506894@nixpkgs.nixlore.dev> <506894.patch.1b27481c417a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506894#discussion_r3110325267
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "MacShot";
> +  version = "3.7.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/sw33tLie/macshot/releases/download/v${finalAttrs.version}/MacShot.dmg";
> +    hash = "sha256-k1p8ijf/kOLOJNHAtJipg1GKuzOoU1OOj8WotqvRTC8=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "sw33tLie";
    repo = "macshot";
    tag = "v${finalAttrs.version}";
    hash = "sha256-k1p8ijf/kOLOJNHAtJipg1GKuzOoU1OOj8WotqvRTC8=";
  };
```
