From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:29 +0000
Message-ID: <538524.rc3536928626@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535208377@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535208377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536928626
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +  env.NANOBOT_SKIP_WEBUI_BUILD = "1";
> +
> +  preBuild = ''
> +    mkdir -p nanobot/web/dist
> +    cp -r ${frontend}/share/nanobot-webui/. nanobot/web/dist/
> +  '';
> +
> +  pythonRelaxDeps = true;

Switched to an explicit list: `boto3`, `dulwich`, `filelock`, `json-repair`, `pypdf`, `qq-botpy` (the only deps whose upstream version bounds nixpkgs does not satisfy).
