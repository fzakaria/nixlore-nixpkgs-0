From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 08 Sep 2025 12:00:22 +0000
Message-ID: <432529.rc2330029298@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2277874944@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2277874944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2330029298
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -63,8 +65,20 @@ let
> [...]
> +              "d '/var/lib/backups/nextcloud' 0750 nextcloud root - -"
> +            ];
> +            services.restic.backups.nextcloud = {
> +              repository = "/var/lib/backups/nextcloud";
> +              passwordFile = toString (pkgs.writeText "password" "password");
> +              initialize = true;
> +
> +              fileBackup.consumer = config.services.nextcloud.fileBackup;

the `provider.consumer` attribute seems used to propagate `input` from the consumer to the provider.
`module-interfaces` had instead had the provider [as a function of `input`](https://github.com/fricklerhandwerk/module-interfaces/blob/caeb171fde3a6ce2dc61f4e59834df9e7bf584a0/example/string-provider.nix#L16), but over here that approach left questions on how to [generate configuration outside of the interface yet contingent on `input`](https://github.com/NixOS/nixpkgs/pull/432529/files#diff-60425e884c8d22815ecefadb60a2b1efdb50ec134701f236ee5a2f561b528ed4R317-R325), as alluded to by @ibizaman:

> It's more general, it's setting some option anywhere in the config tree.

on ideas for mitigation to the mentioned `.consumer` issues, i thought of:

1. juggling the types to prevent flowing upward
    - narrow down / filter the links to just the bits needed to prevent overlap
    - type not the whole but the needed part to prevent overlap
1. getting rid of `.consumer` to get closer to `module-interfaces` again, given that was able to do without the dual link.
1. move up `mkIf` to include what I had moved to `other`? - possibly namespaced such as to make it feel less concerned about recursion.

i've now [made an attempt](https://github.com/ibizaman/nixpkgs/compare/contracts-rfc...KiaraGrouwstra:nixpkgs:contracts-un-dual) to explore that second route (arbitrarily trying to route further options thru an `other` attribute yielded from the `provider` function distinct from its `output`). that ran into infinite recursion errors as well tho - perhaps someone better-versed in the module system might be able to shed light on whether that could be remedied.

the idea of taking stuff through `other` [otherwise seems to work](https://github.com/fricklerhandwerk/module-interfaces/compare/main...KiaraGrouwstra:module-interfaces:other).
