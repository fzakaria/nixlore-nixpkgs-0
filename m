From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uptime-kuma: Make into modular service
Date: Sun, 22 Mar 2026 08:00:18 +0000
Message-ID: <496296.rc2971222887@nixpkgs.nixlore.dev>
In-Reply-To: <496296.patch.a11689e3fcaa@nixpkgs.nixlore.dev>
References: <496296@nixpkgs.nixlore.dev> <496296.patch.a11689e3fcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496296#discussion_r2971222887
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uptime-kuma/service.nix b/pkgs/by-name/up/uptime-kuma/service.nix
> @@ -0,0 +1,123 @@
> [...]
> +  // optionalAttrs (options ? systemd) {
> +    systemd.service = {
> +      description = "Uptime Kuma";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.settings;
> +      # FIXME: Not sure if the proper way is to get pkgs into scope here or move this elsewhere
> +      path = [ unixtools.ping ] ++ optional cfg.appriseSupport apprise;

One option here is to use `runCommand` and `makeWrapper` or `makeBinaryWrapper`. with `makeBinPath`

Also see `finalPackage` convention used in some modules.
