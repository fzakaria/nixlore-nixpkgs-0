From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 3.3.1 -> 3.3.2
Date: Tue, 22 Sep 2026 06:11:48 +0000
Message-ID: <564891.rc4068891272@nixpkgs.nixlore.dev>
In-Reply-To: <564891.rc4066533868@nixpkgs.nixlore.dev>
References: <564891@nixpkgs.nixlore.dev> <564891.rc4066533868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564891#discussion_r4068891272
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
> @@ -181,20 +182,39 @@ buildPythonPackage (
> [...]
> +          sed -i -E 's/"flit_core==[^"]+"/"flit_core"/' pyproject.toml
> +          sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
> +          sed -i -E 's/"packaging==[^"]+"/"packaging"/' pyproject.toml
> +          sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
> +          sed -i -E 's/"pluggy==[^"]+"/"pluggy"/' pyproject.toml
> +          sed -i -E 's/"tomlkit==[^"]+"/"tomlkit"/' pyproject.toml
> +          sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
> +        '';

pythonRelaxDeps doesn't do anything with pyproject AFAIR, it only works with requirements.txt, thus manual patching

upd: I forgot that I had it, removing doesn't break a package, thanks!
