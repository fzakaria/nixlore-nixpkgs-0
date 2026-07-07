From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 07 Jul 2026 15:56:58 +0000
Message-ID: <531455.rc3537892447@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3537892447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -6,118 +6,433 @@
> [...]
> +
> +  netboxManageScript = (
> +    pkgs.writeShellScriptBin "netbox-manage" ''
> +      set -a
> +      ${lib.concatMapStringsSep "\n" (envFile: ''
> +        . "${envFile}"
> +      '') cfg.environmentFiles}
> +      set +a

Small fix applied. With -a/+a env vars from the env files will actually get exported.
