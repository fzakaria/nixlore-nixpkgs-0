From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:12 +0000
Message-ID: <482922.rc2719660404@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660404
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +        include_disk_mounts = cfg.includeDiskMounts;
> +        exclude_disk_mounts = cfg.excludeDiskMounts;
> +
> +        # Authentication - ALL sensitive fields excluded (passed via environment variables)
> +        # Set to empty/default so they don't appear in TOML
> +        private_key = if !hasAnyPrivateKey then "file:${cfg.rootDirectory}/keys/periphery.key" else "";
> +        core_public_keys = [ ]; # Always exclude, use env var
> +        passkeys = [ ]; # Always exclude, use env var

The logic for `private_key` appears to be backwards. When `hasAnyPrivateKey` is false (meaning no private key was configured), it sets `private_key` to the default file path. When a private key IS configured, it sets it to empty string.

According to the PR description, sensitive data should be passed via environment variables. So when a user configures `auth.privateKey`, it should be passed via environment variable (which happens on line 140), and the TOML should have an empty string (which is correct).

However, when no private key is configured, you're setting a default file path in the TOML. This means:
1. If the user sets `auth.privateKey`, it goes in the env var (correct)
2. If the user doesn't set it, it goes in the TOML as a default file path (also correct)

Actually, on second review, this logic seems correct - it's just confusing. Consider adding a comment explaining that when a private key is explicitly configured, it's passed via env var, otherwise the default file path is used in TOML.
