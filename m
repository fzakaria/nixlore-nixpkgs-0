From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Mon, 26 Oct 2026 14:17:04 +0000
Message-ID: <572618.rc4378256386@nixpkgs.nixlore.dev>
In-Reply-To: <572618.rc4241538802@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.rc4241538802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4378256386
X-GitHub-Login: Ma27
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

Yes: tried ed25519 and the yhub-side couldn't determine the key type.
