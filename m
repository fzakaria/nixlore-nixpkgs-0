From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:49:47 +0000
Message-ID: <545814.rc3651688876@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651588628@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651588628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651688876
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +      documentation = [ "https://freenet.org/" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment;
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs command;
> +        User = cfg.user;

I do not think `/etc/freenet-core` is the right location for this directory. In 0.2.106 it is not read-only administrator configuration: Freenet creates the directory, persists the effective configuration to `config.toml`, and saves its fetched gateway set to `gateways.toml` at runtime. Giving the dynamic service a writable `ConfigurationDirectory` under `/etc` would therefore put application-managed mutable state in the system configuration tree.

Keeping it below `StateDirectory` makes those semantics explicit and keeps all private mutable node state under `/var/lib/freenet-core`; the `ExecStartPre` only creates the nested directory that Freenet requires to exist. So I would prefer to keep the current layout.

Drafted with assistance from OpenAI Codex (GPT-5).
