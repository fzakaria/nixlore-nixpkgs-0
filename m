From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 04:43:07 +0000
Message-ID: <440052.rc2458867635@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457086616@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457086616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458867635
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +          pkgs.gzip
> +          pkgs.runc
> +        ]
> +        # From `containerd`
> +        ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +        serviceConfig = {
> +          # Worker must be run as root, because it needs to launch containers
> +          #WorkingDirectory = cfg.workDir;

The comment was a reference to why the concourse worker module has no `user` option, in comparison to the concourse web module which has one.
