From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Fri, 15 Aug 2025 15:55:14 +0000
Message-ID: <432439.rc2279367494@nixpkgs.nixlore.dev>
In-Reply-To: <432439.rc2279270361@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev> <432439.rc2279270361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439#discussion_r2279367494
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
> @@ -2,17 +2,83 @@
> [...]
>      ];
>  
>      systemd.sockets.systemd-userdbd.wantedBy = [ "sockets.target" ];
> +
> +    # OpenSSH requires AuthorizedKeysCommand to be owned only by root.
> +    # Referencing `userdbctl` directly from the Nix store won't work, as
> +    # `/nix/store` is owned by the `nixbld` group.
> +    security.wrappers = lib.mkIf cfg.enableSSHSupport {

It won't work, as OpenSSH trips up on the permissions of `/nix/store` itself, not the target binary. So this means it can't be a symlink to the Nix store. Perhaps your system is set up in a different way so it's not writable by `nixbld` (single-user Nix maybe)? Because on all systems I've seen it is owned and writable by group `nixbld`:

```
[root@MacBook-Pro-2023:~]# ls -hald /nix/store
drwxrwxr-t 4458 root nixbld 22K Aug 14 04:01 /nix/store
```
