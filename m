From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:37:46 +0000
Message-ID: <545814.rc3651664592@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651588628@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651588628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651664592
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +      documentation = [ "https://freenet.org/" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment;
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs command;
> +        User = cfg.user;

Implemented with `DynamicUser` in c17b6cb7a215. Persistent application data stays under `StateDirectory`; adfb4cc7a907 sends logs to the journal and puts the disposable web cache in `CacheDirectory`. I removed the configurable user/group and arbitrary state paths because those do not compose safely with a dynamically allocated UID. The config subdirectory is created by `ExecStartPre` as the dynamic user because Freenet requires it to exist.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
