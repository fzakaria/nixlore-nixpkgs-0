From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Sat, 06 Jun 2026 12:41:43 +0000
Message-ID: <495731.rc3367327366@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3367327366
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,447 @@
> [...]
> +              ++ webServerFlags
> +              ++ commandFlags
> +              ++ cfg.extraArgs;
> +            in
> +            "${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
> +
> +          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +

Would there be any benefit to setting `StateDirectory` instead of exposing the `services.qbit-manage.dataDir` setting (and so e.g. getting tmpfiles integration for free)?
