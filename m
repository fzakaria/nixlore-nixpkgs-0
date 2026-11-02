From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Mon, 02 Nov 2026 13:46:32 +0000
Message-ID: <579651.rc4443127674@nixpkgs.nixlore.dev>
In-Reply-To: <579651.patch.e43844479dd9@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev> <579651.patch.e43844479dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651#discussion_r4443127674
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -180,6 +180,7 @@ in
>            };
>            containers = {
>              default_sysctls = lib.mkDefault [ "net.ipv4.ping_group_range=0 0" ];
> +            init_path = lib.mkDefault "/run/current-system/sw/libexec/podman/catatonit";

`FindInitBinary` in containers/common checks `[containers] init_path` before `[engine] init_path`. So if someone already sets `engine.init_path` (via `containersConf.settings`, a `containers.conf.d` drop-in or `~/.config/containers/containers.conf`), this default now wins over it. `mkDefault` doesn't help because their value is under a different key.

Could this be skipped when `containersConf.settings.engine.init_path` is set (see the snippet on the podman module), and mentioned in the release notes? Existing `--init` containers (distrobox etc.) also keep the old store path as mount source until they're recreated, which would be worth noting there too.
