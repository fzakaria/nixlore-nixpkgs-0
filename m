From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlcore: init at 0.0.4
Date: Fri, 19 Dec 2025 08:35:35 +0000
Message-ID: <471711.rc2634193113@nixpkgs.nixlore.dev>
In-Reply-To: <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
References: <471711@nixpkgs.nixlore.dev> <471711.patch.7e5998202e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471711#discussion_r2634193113
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlcore/default.nix b/pkgs/development/python-modules/yamlcore/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "yamlcore" ];
> +
> +  meta = with lib; {
> +    description = "YAML 1.2 Support for PyYAML";
> +    homepage = "https://github.com/perlpunk/pyyaml-core";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gonsolo ];
> +  };

Using `with lib;` in meta is [not recommended](https://nix.dev/guides/best-practices.html#with-scopes)


```suggestion
  meta = {
    description = "YAML 1.2 Support for PyYAML";
    homepage = "https://github.com/perlpunk/pyyaml-core";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ gonsolo ];
  };
```
