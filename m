From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kanbn: init at 0.6.0
Date: Mon, 20 Jul 2026 13:28:32 +0000
Message-ID: <543850.rc3614625878@nixpkgs.nixlore.dev>
In-Reply-To: <543850.patch.aae6dcb63e45@nixpkgs.nixlore.dev>
References: <543850@nixpkgs.nixlore.dev> <543850.patch.aae6dcb63e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543850#discussion_r3614625878
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanbn.nix b/nixos/modules/services/web-apps/kanbn.nix
> @@ -0,0 +1,211 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # When createLocally is on, default POSTGRES_URL to a peer-auth socket
> +    # connection (only if the user did not set one explicitly).
> +    services.kanbn.database.url = lib.mkIf cfg.database.createLocally (
> +      lib.mkDefault "postgres://${cfg.user}@localhost/kanbn?host=/run/postgresql"
> +    );

The module can be enabled with `services.kanbn.database.createLocally = false` while leaving `services.kanbn.database.url = null` and not providing `POSTGRES_URL` via `environmentFile`/`extraEnvironment`. In that configuration the service will start without any database URL and will likely fail at runtime; adding a module assertion makes the misconfiguration fail fast at evaluation time.
