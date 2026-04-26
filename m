From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sun, 26 Apr 2026 20:13:08 +0000
Message-ID: <501711.rc3144092943@nixpkgs.nixlore.dev>
In-Reply-To: <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r3144092943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  # during first use, they download the gephi .jar. applying a patch that links to the nix store
> +  postPatch = ''
> +    substituteInPlace gephipy/gephipy.py --replace-fail "jvm.start()" 'jvm.start(gephi_jar_path="${gephi-toolkit.passthru.jar}")'
> +  '';
> +
> +  meta = {
> +    description = "A wrapper of Gephi toolkit for Python";

```suggestion
    description = "Wrapper of Gephi toolkit for Python";
```
