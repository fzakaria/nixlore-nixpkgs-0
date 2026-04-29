From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 29 Apr 2026 06:49:10 +0000
Message-ID: <514306.rc3159084762@nixpkgs.nixlore.dev>
In-Reply-To: <514306.rc3155743563@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.rc3155743563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3159084762
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    sqlalchemy = [
> +      # prefect-sqlalchemy
> +    ];
> +  };
> +
> +  makeWrapperArgs = [
> +    # Add the installed directories to the python path so the worker can find them
> +    "--prefix PYTHONPATH : ${makePythonPath finalAttrs.passthru.dependencies}"

Let's keep this for now then and the next time someone can investigate we can remove this potentially.
