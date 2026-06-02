From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sideband: init at 1.9.6
Date: Tue, 02 Jun 2026 19:06:59 +0000
Message-ID: <527067.rc3343753103@nixpkgs.nixlore.dev>
In-Reply-To: <527067.patch.48d8d9cfbb48@nixpkgs.nixlore.dev>
References: <527067@nixpkgs.nixlore.dev> <527067.patch.48d8d9cfbb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527067#discussion_r3343753103
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjus/default.nix b/pkgs/development/python-modules/pyobjus/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyobjus" ];
> +
> +  preCheck = ''
> +    rm -rf pyobjus
> +    make test_lib
> +    mkdir -p ${python.sitePackages}/objc_classes
> +    mv objc_classes/test ${python.sitePackages}/objc_classes

```suggestion
    mkdir -p $out/${python.sitePackages}/objc_classes
    mv objc_classes/test $out/${python.sitePackages}/objc_classes
```
