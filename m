From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 18:20:40 +0000
Message-ID: <495637.rc2873976757@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2873864507@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2873864507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2873976757
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "devpi_web" ];
> +
> +  # devpi uses a monorepo for server, common, client and web
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "web-";
> +  };

```suggestion
    passthru = {
      # bulk updater selects wrong tag
      skipBuilUpdate = true;
      updateScript = gitUpdater {
        # devpi uses a monorepo for server, common, client and web
        rev-prefix = "web-";
    };
```
