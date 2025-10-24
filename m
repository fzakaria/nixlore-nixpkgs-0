From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:54:47 +0000
Message-ID: <440052.rc2458700297@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457008531@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457008531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458700297
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +            '';
> +            identMap = ''
> +              postgres root postgres
> +              concourse-map ${username} ${username}
> +            '';
> +            initialScript = pkgs.writeText "init-sql-script" ''
> +              alter user ${username} with password '${password}';
> +            '';

I don't think this should be done in the module, because when deployed at scale the concourse web server may run on multiple machines and the postgres database may run on another machine.
