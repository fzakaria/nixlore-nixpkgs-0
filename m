From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail,minijail-tools: refactor and migrate to by-name
Date: Sun, 23 Nov 2025 17:05:00 +0000
Message-ID: <464292.rc2554206609@nixpkgs.nixlore.dev>
In-Reply-To: <464292.patch.7492ee15732c@nixpkgs.nixlore.dev>
References: <464292@nixpkgs.nixlore.dev> <464292.patch.7492ee15732c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464292#discussion_r2554206609
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minijail-tools/package.nix b/pkgs/by-name/mi/minijail-tools/package.nix
> @@ -1,34 +1,37 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  pyproject = true;
>    pname = "minijail-tools";
>    inherit (minijail) version src;
>  
>    postPatch = ''
> -    substituteInPlace Makefile --replace /bin/echo echo
> +    substituteInPlace Makefile --replace-fail /bin/echo ${lib.getExe' coreutils "echo"}

What was wrong with getting it from PATH?
