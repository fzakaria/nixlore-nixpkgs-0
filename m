From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:37:55 +0000
Message-ID: <445238.rc3609502861@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609502861
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +
> +          At a **minimum**, the contents of the file must look like this:
> +          ```
> +          MEILI_MASTER_KEY=...master key used by the wanderer backend and frontend, and by meilisearch...
> +          POCKETBASE_ENCRYPTION_KEY=...encryption key used by the wanderer backend, exactly 32 chars long...
> +          ```
> +        '';
> +      };

Tbh I would rather set have a separate option for each secret than a file with all secrets. This would also allow us to reuse `config.services.meilisearch.masterKeyFile`.

We can achieve this via systemd's `LoadCredential`, and have an interface like `environment.MEILI_MASTER_KEY._file` perhaps? Or just `secrets.MEILI_MASTER_KEY` and that loads the file into the environment variable.
