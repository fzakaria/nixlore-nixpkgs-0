From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: harden using suggested hardening options
Date: Sun, 26 Apr 2026 07:19:24 +0000
Message-ID: <513525.rc3143139915@nixpkgs.nixlore.dev>
In-Reply-To: <513525.patch.4b17549ed782@nixpkgs.nixlore.dev>
References: <513525@nixpkgs.nixlore.dev> <513525.patch.4b17549ed782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513525#discussion_r3143139915
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -153,19 +161,80 @@ in
> [...]
> +        ])
> +        ++ (lib.optionals (cfg.disableUpstreamLogging) [
> +          "TS_NO_LOGS_NO_SUPPORT=true"
> +        ]);
> +
> +        User = "tailscaled";
> +        Group = "tailscaled";
> +        SupplementaryGroups = "tss";

```suggestion
        SupplementaryGroups = lib.mkIf (config.security.tpm2.enable)  config.security.tpm2.tssGroup ;
```
