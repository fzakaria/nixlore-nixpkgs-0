From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zellij-no-web overwrite
Date: Mon, 31 Aug 2026 06:47:14 +0000
Message-ID: <558259.rc3892278835@nixpkgs.nixlore.dev>
In-Reply-To: <558259.patch.24916c1e6948@nixpkgs.nixlore.dev>
References: <558259@nixpkgs.nixlore.dev> <558259.patch.24916c1e6948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558259#discussion_r3892278835
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3051,6 +3051,8 @@ with pkgs;
>      nvidiaSupport = true;
>    };
>  
> +  zellij-no-web = zellij-unwrapped.override { withWebServer = false; };

I feel like we should use a nested override here so that `zellij-no-web` gets the same [wrapper][1] as `zellij`. The wrapper handles `extraPackages` for plugin support.

[1]: <https://github.com/NixOS/nixpkgs/blob/60fa1a139878fe7c7a417239807a22715db1d0c3/pkgs/by-name/ze/zellij/package.nix>
```suggestion
  zellij-no-web = (
    zellij.override {
      zellij-unwrapped = (zellij-unwrapped.override { withWebServer = false; });
    }
  );
```
`zellij-no-web` will be identical to the `zellij` wrapper, but with the no-web variant of `zellij-unwrapped` passed in.
