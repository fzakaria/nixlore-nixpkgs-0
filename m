From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sat, 17 Oct 2026 15:41:51 +0000
Message-ID: <445238.rc4303294094@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4303294094
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,364 @@
> [...]
> +        aboutFile = if types.path.check cfg.about then cfg.about else pkgs.writeText "about.md" cfg.about;
> +      };
> +
> +  secrets = filterAttrs (_: v: v != null) cfg.secrets;
> +  webSecrets = filterAttrs (n: _: n == "POCKETBASE_PROXY_SECRET") secrets;
> +
> +  # Exports each loaded credential as an environment variable of the same name before starting `exe`.
> +  withSecrets =

this sounds way more complex then systemd `LoadCredential`, to me.
