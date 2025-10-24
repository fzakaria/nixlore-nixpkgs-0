From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:39:43 +0000
Message-ID: <440052.rc2458659612@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457009382@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457009382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458659612
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +            initialScript = pkgs.writeText "init-sql-script" ''
> +              alter user ${username} with password '${password}';
> +            '';
> +          };
> +          dockerRegistry = {
> +            enable = true;
> +            port = dockerPort;
> +            listenAddress = "0.0.0.0";

By default this is `127.0.0.1`, and the worker will not have access to the registry living on the server.
