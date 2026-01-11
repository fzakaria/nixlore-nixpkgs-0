From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 13:44:12 +0000
Message-ID: <475836.rc2679555689@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656252085@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656252085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679555689
X-GitHub-Login: arianvp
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

yeh agreed if we're gonna do an abstraction this should be a submodule option and not a function. However I am having trouble understanding what this is abstracting over. Currently it just seems to be giving different names to options we already have. What does that gain us?
