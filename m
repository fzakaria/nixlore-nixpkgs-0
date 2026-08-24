From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Mon, 24 Aug 2026 11:02:45 +0000
Message-ID: <554366.rc3842852324@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3842852324
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,125 @@
> [...]
> +        ExecStartPre = "${lib.getExe' coreutils "mkdir"} -p data";
> +        Restart = "always";
> +
> +        StateDirectory = "git-pages";
> +        WorkingDirectory = "/var/lib/git-pages";
> +        BindReadOnlyPaths = [ configOutPath ];
> +
> +        LoadCredential = lib.optional (cfg.secretFile != null) "secrets.toml:${cfg.secretFile}";

To be clear, this should be kept as it can't be configured thru `settings`...
