From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitti3: standardize version number, set updateScript
Date: Sat, 13 Dec 2025 21:56:31 +0000
Message-ID: <444822.rc2616551830@nixpkgs.nixlore.dev>
In-Reply-To: <444822.patch.10295c91c5dc@nixpkgs.nixlore.dev>
References: <444822@nixpkgs.nixlore.dev> <444822.patch.10295c91c5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444822#discussion_r2616551830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/kitti3.nix b/pkgs/applications/window-managers/i3/kitti3.nix
> @@ -32,6 +33,25 @@ buildPythonApplication {
>      i3ipc
>    ];
>  
> +  passthru.updateScript = writeScript "update-${pname}" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p git common-updater-scripts perl tomlq
> +    tmpdir="$(mktemp -d)"

```suggestion
    tmpdir="$(mktemp -d)"
    trap EXIT "rm -rf $tmpdir"
```
not sure if exit is correct here
