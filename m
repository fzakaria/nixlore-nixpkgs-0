From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.27 -> 2.29; nixos/aesmd: update
Date: Thu, 11 Jun 2026 03:34:46 +0000
Message-ID: <524479.rc3393082777@nixpkgs.nixlore.dev>
In-Reply-To: <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
References: <524479@nixpkgs.nixlore.dev> <524479.patch.ccf6ab0bff54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524479#discussion_r3393082777
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -70,12 +70,6 @@ in
> [...]
>        default = { };
>        type = types.submodule {
> -        options.whitelistUrl = mkOption {
> -          type = with types; nullOr str;
> -          default = null;
> -          example = "http://whitelist.trustedservices.intel.com/SGX/LCWL/Linux/sgx_white_list_cert.bin";
> -          description = "URL to retrieve authorized Intel SGX enclave signers.";
> -        };

> Ensure that removed options are declared with `mkRemovedOptionModule`

You will need the required changes here: https://github.com/NixOS/nixpkgs/pull/505172/changes
