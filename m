From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make systemd-nspawn@.service optional
Date: Sat, 06 Dec 2025 04:56:12 +0000
Message-ID: <468325.rc2594516419@nixpkgs.nixlore.dev>
In-Reply-To: <468325.patch.34cd6f48694b@nixpkgs.nixlore.dev>
References: <468325@nixpkgs.nixlore.dev> <468325.patch.34cd6f48694b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468325#discussion_r2594516419
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -181,7 +181,7 @@ let
>      "machines.target"
>      "systemd-machined.service"
>    ]
> -  ++ [
> +  ++ optionals.cfg.package.withNpawn [

You need to close and reopen the list so that the two units below this aren't excluded
