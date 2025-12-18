From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:19:21 +0000
Message-ID: <434461.rc2630643706@nixpkgs.nixlore.dev>
In-Reply-To: <434461.patch.af47bd53b675@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.patch.af47bd53b675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630643706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greenback/default.nix b/pkgs/development/python-modules/greenback/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "greenback";
> +  version = "1.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "oremanj";
> +    repo = "greenback";
> +    rev = "v${version}";

These are tags upstream as well, so:


```suggestion
    tag = "v${version}";
```

Avoids problems when upstream (accidentally) pushes a branch with the same name.
