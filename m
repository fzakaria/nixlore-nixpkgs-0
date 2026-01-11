From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 04:53:15 +0000
Message-ID: <475836.rc2679230642@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656252085@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656252085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679230642
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -302,24 +302,11 @@ in
> [...]
> -              else
> -                {
> -                  LoadCredential = [ "radicle:${cfg.privateKeyFile}" ];
> -                  BindReadOnlyPaths = [
> -                    "/run/credentials/radicle-node.service/radicle:${env.RAD_HOME}/keys/radicle"
> -                  ];
> -                };
> +              (utils.systemdUtils.types.credentialConfig {

I think `id` should not be returned but made a submodule option, rather called `name` to match `systemd-creds encrypt --name`, and `credentialConfig` should generate `serviceConfig`'s content directly.
