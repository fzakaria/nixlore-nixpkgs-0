From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Sun, 11 Oct 2026 12:19:26 +0000
Message-ID: <572618.rc4241538802@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.5cebb1d3ef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4241538802
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -80,11 +86,32 @@ let
> [...]
> +  mkJWTPrivateKeySetupService = service: humanServiceName: defaults: {
> +    description = "Key setup for ${humanServiceName}";
> +    path = [ pkgs.openssl.bin ];
> +    unitConfig.ConditionPathExists = "!%S/${service}/private.pem";
> +
> +    serviceConfig = defaults // {
> +      Type = "oneshot";
> +      ExecStart = "openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out private.pem";

Is that the only supported key type?
