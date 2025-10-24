From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 04:44:25 +0000
Message-ID: <440052.rc2458871319@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457088193@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457088193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458871319
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +          #ProtectKernelLogs = true;
> +          #LockPersonality = true;
> +          #MemoryDenyWriteExecute = true;
> +          #RestrictRealtime = true;
> +          #RestrictSUIDSGID = true;
> +          #PrivateMounts = true;
> +
> +          #RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];

These are sandboxing options. They're enabled for the server but not the worker. I put them here to show that if we impose these sandboxing options, the worker process would not be able to do work. This has something to do with containers.
