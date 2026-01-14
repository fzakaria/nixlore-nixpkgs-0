From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 14 Jan 2026 07:19:22 +0000
Message-ID: <471712.rc2689255000@nixpkgs.nixlore.dev>
In-Reply-To: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2689255000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    tkinter
> +    yamlcore
> +  ];
> +
> +  postInstall = ''
> +    site_packages=$out/${python3Packages.python.sitePackages}
> +    cp -r $src/librelane/scripts $site_packages/librelane/
> +    cp -r $src/librelane/examples $site_packages/librelane/

```suggestion
    cp -r librelane/scripts $out/${python3Packages.python.sitePackages}/librelane/
    cp -r librelane/examples $out/${python3Packages.python.sitePackages}/librelane/
```
we do not want to skip eg: patches
