From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:43:13 +0000
Message-ID: <573013.rc4319176133@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319176133
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +      settings = lib.mkOption {
> +        description = ''
> +          AFFiNE server settings.
> +              You can specify secret values in this configuration by setting somevalue._secret = "/path/to/file" instead of setting somevalue directly.
> +              Refer to https://github.com/toeverything/affine/releases/latest/download/config.schema.json
> +        '';
> +
> +        type = lib.types.submodule {

this is a lot of config and prone to drift, since `freeformType = jsonFormat.type` already accepts anything, I would just keep typed options for values the module itself reads (`server.host`, `server.port`, `server.listenAddr`, `server.https`, the storage `provider`s), and set the rest as plain values with `lib.mkDefault` in `config`

for example, options like `payment.showLifetimePrice` or `client.versionControl` don't seem worth declaring at all
