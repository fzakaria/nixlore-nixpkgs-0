From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 25 Dec 2025 00:42:16 +0000
Message-ID: <440052.rc2646383221@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2645582581@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2645582581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2646383221
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,220 @@
> [...]
> +          #PrivateMounts = true;
> +
> +          #RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
> +
> +          # Do not filter control groups and system calls since this needs to run a container runtime
> +        };
> +        environment = {
> +          CONCOURSE_WORK_DIR = cfg.workDir;

Same reason as above. it is not a good idea.
