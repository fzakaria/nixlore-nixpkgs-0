From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.identify: remove editdistance-s dependency; python3Packages.editdistance-s: remove
Date: Fri, 01 Aug 2025 04:59:05 +0000
Message-ID: <430024.rc2246910445@nixpkgs.nixlore.dev>
In-Reply-To: <430024.patch.da31c0c8d04d@nixpkgs.nixlore.dev>
References: <430024@nixpkgs.nixlore.dev> <430024.patch.da31c0c8d04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430024#discussion_r2246910445
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
> @@ -25,8 +25,11 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  propagatedNativeBuildInputs = [ cffi ];
> +
> +  propagatedBuildInputs = [ cffi ];
> +
>    dependencies = [

Still should go to the existing attrs
```suggestion
  build-system = [
    setuptools
    cffi
  ];

  dependencies = [
    cffi
```
