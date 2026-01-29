From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:43:17 +0000
Message-ID: <485079.rc2742800024@nixpkgs.nixlore.dev>
In-Reply-To: <485079.rc2742706809@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.rc2742706809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2742800024
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -44,9 +45,9 @@ let
> [...]
>    # Remove null values, so we can document optional values that don't end up in the generated TOML file.
>    filterConfig = converge (filterAttrsRecursive (_: v: v != null));
> -  serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.serverSettings);
> -  clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.clientSettings);
> -  unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unixSettings);
> +  serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.server.settings);
> +  clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.client.settings);
> +  unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unix.settings);

But settings are a freeform module which generates `toml` config. `sshIntegration` influences [sshd_config](https://github.com/NixOS/nixpkgs/pull/485079/changes#diff-cfbafac7f69ef08195582e6ca44f31554e7fb962c3f7cfa5460a2f8fe6913f9aR1109-R1121) independently of kani config. If your form is standard, I can adopt it, but how should the following config be restructured:

```nix
{
  services.kanidm = {
    client.settings.uri = "https://idm.example.org/";
    unix = {
      enable = true;
      sshIntegration = true;
      settings = { # verbatim to TOML
        kanidm.pam_allowed_login_groups = [ "unix-allowed" ];
      };
    };
  };
}
```

I don't see where I should move `enable` and `sshIntegration`.
