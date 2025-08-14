From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-desktopeditors-unwrapped: init at 9.0.4
Date: Thu, 14 Aug 2025 08:14:11 +0000
Message-ID: <431070.rc2275832514@nixpkgs.nixlore.dev>
In-Reply-To: <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev> <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070#discussion_r2275832514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib,share}
> +
> +    mv usr/bin/* $out/bin
> +    mv usr/share/* $out/share/
> +    mv opt/onlyoffice/desktopeditors $out/share

```suggestion
    mkdir -p $out
    mv usr/{bin,share} $out
    mv opt/onlyoffice/desktopeditors $out/share
```

Cleanup
