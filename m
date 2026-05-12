From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: fix scrub command
Date: Tue, 12 May 2026 08:05:29 +0000
Message-ID: <518198.rc3224728411@nixpkgs.nixlore.dev>
In-Reply-To: <518198.patch.84ef80c6e737@nixpkgs.nixlore.dev>
References: <518198@nixpkgs.nixlore.dev> <518198.patch.84ef80c6e737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518198#discussion_r3224728411
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -365,7 +365,11 @@ in
>                    "sleep.target"
>                  ];
>  
> -                script = "${lib.getExe cfg.package} data scrub ${fs}";
> +                script =
> +                  if lib.versionOlder cfg.package.version "v1.34.0" then
> +                    "${lib.getExe cfg.package} data scrub ${fs}"
> +                  else

Nit: the module could set `serviceConfig.ExecStart` instead of `script` to skip having to go through a shell. Then `utils.escapeSystemdExecArg` could be used to escape the FS path.
