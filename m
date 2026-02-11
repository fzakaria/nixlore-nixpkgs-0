From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Wed, 11 Feb 2026 15:55:57 +0000
Message-ID: <488508.rc2794079003@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.6e92ac9c5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2794079003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -730,8 +730,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postConfigure = ''
>      substituteInPlace config.h \
>        --replace "POLKIT_AGENT_BINARY_PATH" "_POLKIT_AGENT_BINARY_PATH" \
> -      --replace "SYSTEMD_BINARY_PATH" "_SYSTEMD_BINARY_PATH" \
> -      --replace "SYSTEMD_CGROUP_AGENTS_PATH" "_SYSTEMD_CGROUP_AGENT_PATH"
> +      --replace "SYSTEMD_BINARY_PATH" "_SYSTEMD_BINARY_PATH"

Should this not be --replace-fail to catch such things in future updates?
