From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydroxide: init module
Date: Thu, 09 Oct 2025 06:22:39 +0000
Message-ID: <444924.rc2415686163@nixpkgs.nixlore.dev>
In-Reply-To: <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
References: <444924@nixpkgs.nixlore.dev> <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444924#discussion_r2415686163
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/hydroxide.nix b/nixos/modules/services/mail/hydroxide.nix
> @@ -0,0 +1,236 @@
> [...]
> +          ${lib.optionalString (cfg.authfile != null) ''
> +            ln -sfn "$CREDENTIALS_DIRECTORY/auth" $STATE_DIRECTORY/auth.json
> +          ''}
> +          export XDG_CONFIG_HOME="$STATE_DIRECTORY/.."
> +          ${lib.getExe cfg.package} ${globalArgs} serve
> +        '';
> +
> +      serviceConfig = {

These suggestions were so close to each other, so I just took them all in one comment:

- You're reimplementing `lib.cli.toGNUCommandLineShell`
- The environment variable can be determined outside the script.
- The symlinking command should probably go to the prestart phase.
- With the `ln` command and `serve` command split, they don't need a bash wrapper and can go directly to `ExecStartPre` and `ExecStart`

```suggestion
      environment.XDG_CONFIG_HOME = "%S/..";

      serviceConfig = {
        ExecStartPre = lib.mkIf (cfg.authfile != null) ''
          ln -sfn "$CREDENTIALS_DIRECTORY/auth" $STATE_DIRECTORY/auth.json
        '';
        ExecStart = let
          globalArgs = lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } {
            inherit (cfg) debug api-endpoint app-version;

            disable-smtp = !cfg.smtp.enable;
            disable-imap = !cfg.imap.enable;
            disable-carddav = !cfg.carddav.enable;

            tls-cert = cfg.tls.cert;
            tls-key = cfg.tls.key;
            tls-client-ca = cfg.tls.client-ca;

            smtp-host = cfg.smtp.host;
            smtp-port = cfg.smtp.port;

            imap-host = cfg.imap.host;
            imap-port = cfg.imap.port;

            carddav-host = cfg.carddav.host;
            carddav-port = cfg.carddav.port;
          };
        in "${lib.getExe cfg.package} ${globalArgs} serve";
```
