From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Sun, 23 Aug 2026 03:25:04 +0000
Message-ID: <530025.rc3837611108@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3837611108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_6/package.nix b/pkgs/by-name/ne/netbox_4_6/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    mkdocs-material-extensions
> +    mkdocstrings
> +    mkdocstrings-python
> +  ];
> +
> +  postBuild = ''
> +    PYTHONPATH=$PYTHONPATH:netbox/
> +    ${py.interpreter} -m mkdocs build

```suggestion
    ${py.pythonOnBuildForHost.interpreter} -m mkdocs build
```
