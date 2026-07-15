From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Wed, 15 Jul 2026 00:35:14 +0000
Message-ID: <496769.rc3583615193@nixpkgs.nixlore.dev>
In-Reply-To: <496769.rc2909874004@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.rc2909874004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r3583615193
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +
> +      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
> +        user = "root";
> +        group = "root";
> +        mode = "0700";
> +      };
> +
> +      mounts = lib.optional isCustomDataDir {

Looking at other services that do this and I'm not seeing any approaches that support a completely arbitrary directory that actually work with `DynamicUser`. wiki-js [only allows customizing the state directory](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/web-apps/wiki-js.nix).

The `ExecStartPre` solution looks promising, I'll mess with that!
