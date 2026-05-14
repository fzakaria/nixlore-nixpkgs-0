From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 01:49:44 +0000
Message-ID: <519226.rc3238558991@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3238283501@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3238283501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3238558991
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };

to be honest I saw enough packages doing it that I didn't check. see:

```
$ rg -l 'nix-update-script' $(rg fetchYarnBerryDeps -l) | sort
pkgs/by-name/af/affine/package.nix
pkgs/by-name/ak/akkoma-admin-fe/package.nix
pkgs/by-name/co/cockpit-zfs/package.nix
pkgs/by-name/co/corepack/package.nix
pkgs/by-name/gr/grafana/package.nix
pkgs/by-name/in/insulator2/package.nix
pkgs/by-name/ka/katex/package.nix
pkgs/by-name/ou/outline/package.nix
pkgs/by-name/ro/rocketchat-desktop/package.nix
pkgs/by-name/ya/yarn-lock-converter/package.nix
pkgs/by-name/yt/ytmdesktop/package.nix
```

If this is broken then all those packages need to be fixed...
