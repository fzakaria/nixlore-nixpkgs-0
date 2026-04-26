From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: harden using suggested hardening options
Date: Sun, 26 Apr 2026 07:19:06 +0000
Message-ID: <513525.rc3143139654@nixpkgs.nixlore.dev>
In-Reply-To: <513525.patch.4b17549ed782@nixpkgs.nixlore.dev>
References: <513525@nixpkgs.nixlore.dev> <513525.patch.4b17549ed782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513525#discussion_r3143139654
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -142,6 +142,14 @@ in
> [...]
> +
> +    users.users.tailscaled = {
> +      isSystemUser = true;
> +      group = "tailscaled";
> +      extraGroups = [ "tss" ];
> +    };
> +    users.groups.tailscaled = { };
> +    users.groups.tss = { };

```suggestion
    users.users.tailscaled = {
      isSystemUser = true;
      group = "tailscaled";
      extraGroups = lib.mkIf (config.security.tpm2.enable) [ config.security.tpm2.tssGroup ];
    };
    users.groups.tailscaled = { };
```

This shouldn't need to create that group, as it is already covered by the [security.tpm2.tssGroup](https://search.nixos.org/options?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=security.tpm2.&show=option:security.tpm2.tssGroup) option.
