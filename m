From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Mon, 12 Jan 2026 21:36:00 +0000
Message-ID: <475836.rc2683984813@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656252085@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656252085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2683984813
X-GitHub-Login: eliasvasylenko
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

OK it's now given as a more conventional submodule option, with a default, and optionally non-overridable (since some systemd services expect you to stick to well-known credential names).
