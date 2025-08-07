From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 07 Aug 2025 08:20:36 +0000
Message-ID: <430835.rc2259519585@nixpkgs.nixlore.dev>
In-Reply-To: <430835.patch.b69da1bd4f60@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.patch.b69da1bd4f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2259519585
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -59,11 +62,16 @@ in
> [...]
>  
> +    # for polkit rules
> +    environment.systemPackages = [ cfg.package ];
> +    services.dbus.packages = [ cfg.package ];
>      systemd.packages = [ cfg.package ];
>  
>      systemd.services.sing-box = {
>        preStart = utils.genJqSecretsReplacementSnippet cfg.settings "/run/sing-box/config.json";

```suggestion
      serviceConfig = {
        ExecStartPre = [
          "+${pkgs.writeShellScript "gen-sing-box-config" ''
            ${utils.genJqSecretsReplacementSnippet cfg.settings "/run/sing-box/config.json"}
            chown -R --reference=/run/sing-box /run/sing-box/config.json
          ''}"
        ];
      };
```

If we switch to the `sing-box` user, then this might be necessary. We need to ensure that `genJqSecretsReplacementSnippet` can still access the secret files that the `sing-box` user lacks permission for (since they were previously accessed as root).
