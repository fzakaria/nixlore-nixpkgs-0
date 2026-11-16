From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-media-driver: allow disabling unfree code, fix license
Date: Mon, 16 Nov 2026 14:40:49 +0000
Message-ID: <587674.rc4587136933@nixpkgs.nixlore.dev>
In-Reply-To: <587674.patch.eee88faf27bf@nixpkgs.nixlore.dev>
References: <587674@nixpkgs.nixlore.dev> <587674.patch.eee88faf27bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587674#discussion_r4587136933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5529,6 +5529,10 @@ with pkgs;
>      callPackages ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { }
>    );
>  
> +  intel-media-driver-free = callPackage ../by-name/in/intel-media-driver/package.nix {
> +    enableUnfree = false;
> +  };

```suggestion
  intel-media-driver-free = intel-media-driver.override {
    enableUnfree = false;
  };
```
