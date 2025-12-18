From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Thu, 18 Dec 2025 09:24:04 +0000
Message-ID: <471934.rc2630249872@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2630249872
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,173 @@
> [...]
> +      );
> +      default = { };
> +      example = {
> +        "pbh.log.level" = "DEBUG";
> +        "pbh.apiToken" = "secret";
> +      };
> +      description = ''
> +        Application settings passed as Java System Properties (`-Dkey=value`).

The `settings` option is passed directly as Java system properties via `-Dkey=value` on the `ExecStart` command line, and the example explicitly encourages putting an API token into `pbh.apiToken`. Placing secrets in `cfg.settings` will expose them in the process command line (e.g. via `ps` or `/proc/$PID/cmdline`) to any local user with process-list access, allowing them to capture the token and impersonate or control the PeerBanHelper instance. Prefer configuring secrets via a dedicated configuration file or restricted environment file not visible in the process list, and reserve `settings` for non-sensitive options.
```suggestion
        "pbh.log.format" = "json";
      };
      description = ''
        Application settings passed as Java System Properties (`-Dkey=value`).

        Note: Do not put secrets (such as API tokens, passwords, or private keys)
        in this option. Values are passed on the process command line and may be
        visible to local users via process listings. Prefer configuring secrets
        via a dedicated configuration file or restricted environment file.
```
