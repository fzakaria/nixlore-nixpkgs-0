From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Mon, 19 Oct 2026 05:53:12 +0000
Message-ID: <445238.rc4310724359@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc4303294094@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc4303294094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4310724359
X-GitHub-Login: charludo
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

I mean... It is using `LoadCredential`. I've pushed a simplification of the wrapper, but I don't really see a way around it. `LoadCredential` puts the path to a secret in an env var, we need the actual secret in the env var, since wanderer doesn't know how to read these from file.
