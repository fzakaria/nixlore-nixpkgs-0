From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork
Date: Mon, 28 Sep 2026 10:06:37 +0000
Message-ID: <527083.rc4120913825@nixpkgs.nixlore.dev>
In-Reply-To: <527083.rc4110490295@nixpkgs.nixlore.dev>
References: <527083@nixpkgs.nixlore.dev> <527083.rc4110490295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527083#discussion_r4120913825
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gixy/package.nix b/pkgs/by-name/gi/gixy/package.nix
> @@ -1,81 +1,57 @@
> [...]
>  
> -  nativeCheckInputs = [ python.pkgs.pytestCheckHook ];
> +  pythonImportsCheck = [ "gixy" ];
>  
> -  pythonRemoveDeps = [ "argparse" ];
> +  # The pytest suite needs fixtures that don't ship in the PyPI sdist;
> +  # the import check above is the smoke test.
> +  doCheck = false;

Please check the AI contribution guidelines, in particular the commit message requirement
