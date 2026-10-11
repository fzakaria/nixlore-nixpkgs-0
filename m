From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 11 Oct 2026 21:39:46 +0000
Message-ID: <552103.rc4243333991@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4243333991
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +        after = [ "stalwart.service" ];
> +        serviceConfig =
> +          let
> +            shortBashScript = script: "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg script}";
> +          in
> +          {
> +            Type = "oneshot";
> +            LoadCredential =

Limiting `LoadCredential=` to only `password` makes it impossible to reference any credentials in the provision config as in the example below:
```Nix
        DnsServer = {
          reconcile = false;
          match = null;
          objects = {
            "dns-hetzner-mydomain.tld" = variant "Hetzner" {
              description = "Hetzner DNS for zone mydomain.tld";
              secret = variant "File" {
                filePath = "/run/credentials/stalwart.service/stalwart.hetzner-dns-token.mydomain.tld";
              };
            };
          };
        };

```

I worked around this limitation with this snippet in my config:
```Nix
  systemd.services.stalwart-provision.serviceConfig.LoadCredential =
  let
    cfg = config.services.stalwart;
    # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
    adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
  in
  lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);
```

This is basically copied & pasted from `stalwart/default.nix`.
Maybe just inheriting `LoadCredential=` from the default module/config would make sense here?
