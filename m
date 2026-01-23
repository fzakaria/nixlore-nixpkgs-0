From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:11 +0000
Message-ID: <482922.rc2719660376@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660376
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -292,37 +723,52 @@ in
> [...]
> +        # 1. Generated environment file with sensitive data (all *File options and direct config)
> +        # 2. User-provided environmentFile (if specified)
> +        EnvironmentFile =
> +          lib.optional needsEnvScript "-/run/komodo-periphery/env"
> +          ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +
> +        RuntimeDirectory = lib.mkIf needsEnvScript "komodo-periphery";
> +        RuntimeDirectoryMode = lib.mkIf needsEnvScript "0700";

`RuntimeDirectory` should always be set, not conditionally. The RuntimeDirectory is needed for the environment file at `/run/komodo-periphery/env`, which is referenced in `EnvironmentFile` on line 767. If `needsEnvScript` is false but later becomes true (or vice versa), the directory won't exist.

Additionally, the ExecStartPre script on line 745 expects the RuntimeDirectory to exist (it writes to `/run/komodo-periphery/env`), but the directory is only created if needsEnvScript is true. While they're currently in sync, this creates a tight coupling that could break if the logic changes.

Consider always setting `RuntimeDirectory = "komodo-periphery"` and `RuntimeDirectoryMode = "0700"` for consistency and to avoid future issues.
```suggestion
        RuntimeDirectory = "komodo-periphery";
        RuntimeDirectoryMode = "0700";
```
