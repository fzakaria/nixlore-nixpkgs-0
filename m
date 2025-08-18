From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:38:42 +0000
Message-ID: <433873.rc2281174183@nixpkgs.nixlore.dev>
In-Reply-To: <433873.rc2278181339@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.rc2278181339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2281174183
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
> @@ -0,0 +1,81 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.zero-cache = {
> +      description = "Zero Cache";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${zero-cache}/bin/zero-cache-wrapped";

You can use the `lib.mkPackageOption` function to simplify the `package` option definition.
