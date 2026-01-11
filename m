From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 20:10:59 +0000
Message-ID: <475836.rc2680195687@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656252085@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656252085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2680195687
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

Systemd config for systemd.exec seems to use ID/name almost interchangeably, saying things like "takes a textual ID to use as name" and "If the file system path is omitted it is chosen identical to the credential name"...

Since it describes the syntax as `ID[:PATH],` I thought maybe ID was more appropriate in this context, but honestly I'm not sure if the distinction is meaningful. Happy to just go back to "name".

But sure, I agree that it is nicer to have this as a submodule option rather than trying to parse it out of the string. Since everyone seems to be onboard with breaking backwards compat I'll try it that way round.
