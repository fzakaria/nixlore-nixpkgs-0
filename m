From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sat, 08 Aug 2026 18:09:09 +0000
Message-ID: <548530.rc3741275814@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3741275814
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dispatcharr.nix b/nixos/modules/services/web-apps/dispatcharr.nix
> @@ -0,0 +1,276 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "dispatcharr";
> +        Group = "dispatcharr";
> +        EnvironmentFile = cfg.secretKeyFile;
> +        StateDirectory = "dispatcharr";
> +        StateDirectoryMode = "0750";
> +        WorkingDirectory = cfg.dataDir;

A lot of this seems to be the same between services. Can we put it in a `let ... in` instead, e.g., as `commonServiceConfig`? It would make future systemd hardening easier too (if you have the time, it'd be nice to have that in this PR too, but not a requirement).
