From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add extraArgs option
Date: Tue, 09 Dec 2025 00:45:47 +0000
Message-ID: <460724.rc2600649135@nixpkgs.nixlore.dev>
In-Reply-To: <460724.patch.22f19b998281@nixpkgs.nixlore.dev>
References: <460724@nixpkgs.nixlore.dev> <460724.patch.22f19b998281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460724#discussion_r2600649135
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -276,6 +276,11 @@ in
>                  ];
>                  description = "What actions can be performed with this SSH key. See ssh_filter_btrbk(1) for details";
>                };
> +              extraArgs = mkOption {
> +                type = str;
> +                description = "Additional arguments to pass to ssh_filter_btrbk";
> +                example = "--log --restrict-path <path>";
> +              };

```suggestion
              extraArgs = mkOption {
                type = listOf str;
                description = "Additional arguments to pass to ssh_filter_btrbk.";
                default = [];
                example = [
                  "--log"
                  "--restrict-path <path>"
                ];
              };
```
`extraArgs` are usually defined as a list, you can then convert it to a string via `lib.escapeShellArgs`.
