From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 21:35:47 +0000
Message-ID: <495637.rc2874777738@nixpkgs.nixlore.dev>
In-Reply-To: <495637.patch.b3f02b0c5b8b@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.patch.b3f02b0c5b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2874777738
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-server/package.nix b/pkgs/by-name/de/devpi-server/package.nix
> @@ -1,4 +1,27 @@
> [...]
> +  extraPackages ? (ps: [ ]),
> +}:
>  
> -with python3Packages;
> -toPythonApplication devpi-server
> +let
> +  pythonEnv = python3.withPackages (ps: [ ps.devpi-server ] ++ extraPackages ps);
> +  server = python3.pkgs.devpi-server;

(Just FYI: This is the original version from `unwrapped.nix` that was moved there in the parent commit.)
