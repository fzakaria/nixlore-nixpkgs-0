From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771040@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740240064@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740240064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771040
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +    systemd.services.freenet-core = {
> +      description = "Freenet node";
> +      documentation = [ "https://freenet.org/" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        HOME = stateDir;

`HOME=/var/lib/freenet-core` was sufficient for the upstream XDG fallback, but on reflection the web cache is disposable data and should not share the persistent state directory. adfb4cc7a907 adds `CacheDirectory = "freenet-core"` and sets `XDG_CACHE_HOME=/var/cache/freenet-core`, while configuration, keys, and the database remain under `StateDirectory`. The VM asserts that both managed directories are created.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
