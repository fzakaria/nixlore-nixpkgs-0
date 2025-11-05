From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Wed, 05 Nov 2025 21:29:38 +0000
Message-ID: <457573.rc2496242945@nixpkgs.nixlore.dev>
In-Reply-To: <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2496242945
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -79,12 +81,29 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
> -      script = "${cfg.package}/bin/oink -c ${oinkConfig}";
> +      script =
> +        lib.optionalString (cfg.apiKeyFile != null) "OINK_OVERRIDE_APIKEY=\"$(cat ${cfg.apiKeyFile})\" "
> +        + lib.optionalString (
> +          cfg.secretApiKeyFile != null
> +        ) "OINK_OVERRIDE_SECRETAPIKEY=\"$(cat ${cfg.secretApiKeyFile})\" "
> +        + "${cfg.package}/bin/oink -c ${oinkConfig}";

maybe something like this is a bit cleaner?

```suggestion
      script = "${cfg.package}/bin/oink -c ${oinkConfig}";
      environment = lib.mkMerge [
        (lib.optionalAttrs (cfg.apiKeyFile != null) {
          OINK_OVERRIDE_APIKEY = builtins.readFile cfg.apiKeyFile;
        })
        (lib.optionalAttrs (cfg.secretApiKeyFile != null) {
          OINK_OVERRIDE_SECRETAPIKEY = builtins.readFile cfg.secretApiKeyFile;
        })
      ];
```
