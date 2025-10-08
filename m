From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Wed, 08 Oct 2025 10:55:50 +0000
Message-ID: <449251.rc2413463171@nixpkgs.nixlore.dev>
In-Reply-To: <449251.patch.c87c529c2cd1@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev> <449251.patch.c87c529c2cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#discussion_r2413463171
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -400,3 +400,5 @@
>  - The `open-webui` package's postgres support have been moved to optional dependencies to comply with upstream changes in 0.6.26.
>  
>  - `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
> +
> +- The creation of user home directories is now handled by `systemd-tmpfiles` instead of an activation script. This resolves a race condition where home directories could be created before the `/home` filesystem was mounted (see [#6481](https://github.com/NixOS/nixpkgs/issues/6481) for details).

```suggestion
- The creation of user home directories is now handled by `systemd-tmpfiles` for the perl based user management. This resolves a race condition where home directories could be created before the `/home` filesystem was mounted (see [#6481](https://github.com/NixOS/nixpkgs/issues/6481) for details).
```
