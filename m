From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 19:51:56 +0000
Message-ID: <573013.rc4318166927@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4318166927
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +            User = cfg.user;
> +            Group = cfg.group;
> +            WorkingDirectory = cfg.dataDir;
> +            ExecStart = "${cfg.package}/bin/affine-server";
> +            Restart = "on-failure";
> +            RestartSec = "5s";
> +
> +            RuntimeDirectoryMode = "0700";

```suggestion
            StateDirectory = [
              "affine"
              "affine/.affine"
              "affine/.affine/config"
              "affine/storage"
            ];
            StateDirectoryMode = "0750";
```
