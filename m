From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 04:43:20 +0000
Message-ID: <440052.rc2458868269@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457087183@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457087183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458868269
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +        # From `containerd`
> +        ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +        serviceConfig = {
> +          # Worker must be run as root, because it needs to launch containers
> +          #WorkingDirectory = cfg.workDir;
> +          StateDirectory = cfg.workDir;
> +          StateDirectoryMode = "0777";
> +          #UMask = "0007";

old config, which should be deleted.
