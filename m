From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:33:01 +0000
Message-ID: <573013.rc4319094836@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319094836
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +            crypto = lib.mkOption {
> +              description = "Cryptography settings";
> +              type = lib.types.submodule {
> +                freeformType = jsonFormat.type;
> +                options = {
> +                  privateKey = lib.mkOption {
> +                    type = lib.types.either secret (lib.types.nullOr lib.types.str);
> +                    description = "The private key for used by the crypto module to create signed tokens or encrypt data.\n@default \"\"\n@environment `AFFINE_PRIVATE_KEY`";

```suggestion
                    type = lib.types.nullOr secret;
                    default = null;
                    description = ''
                      Private key used to sign tokens and encrypt data.
                      If `null`, a key is generated on first start and stored in
                      {file}`/var/lib/affine/.affine/config/private.key`.
                    '';
```

* there's no default even though `self-host-predeploy.js` already generates `~/.affine/config/private.key` when it's missing, the test relies on this via `null`
* cleans up TS doc markup
* the current type allows a plaintext key getting into the store
