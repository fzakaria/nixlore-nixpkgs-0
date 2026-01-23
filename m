From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:10 +0000
Message-ID: <482922.rc2719660357@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660357
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +        # Authentication - ALL sensitive fields excluded (passed via environment variables)
> +        # Set to empty/default so they don't appear in TOML
> +        private_key = if !hasAnyPrivateKey then "file:${cfg.rootDirectory}/keys/periphery.key" else "";
> +        core_public_keys = [ ]; # Always exclude, use env var
> +        passkeys = [ ]; # Always exclude, use env var
> +
> +        # Inbound mode
> +        server_enabled = actualServerEnabled;

The `inbound.serverEnabled` option documentation (line 446) states "If null, defaults to false when `outbound.coreAddress` is defined, otherwise true." However, this logic is not implemented in the configuration generation.

On line 38-39, `actualServerEnabled` only considers the old `serverEnabled` option and the new `inbound.serverEnabled` option, but doesn't implement the automatic default based on `outbound.coreAddress`.

The configuration should include logic like:
```
actualServerEnabled = 
  if usingOldServerEnabled then cfg.serverEnabled 
  else if cfg.inbound.serverEnabled != null then cfg.inbound.serverEnabled
  else if cfg.outbound.coreAddress != "" then false
  else true;
```
