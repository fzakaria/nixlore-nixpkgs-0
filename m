From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calceph: init at 4.0.5
Date: Mon, 01 Sep 2025 02:16:08 +0000
Message-ID: <438803.rc2312763703@nixpkgs.nixlore.dev>
In-Reply-To: <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
References: <438803@nixpkgs.nixlore.dev> <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438803#discussion_r2312763703
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "calceph";
> +  version = "4.0.5";
> +  src = fetchzip {
> +    url = "https://www.imcce.fr/content/medias/recherche/equipes/asd/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-s42PQd2LEN+zwglNDjhUoofv+RdVyvpD3Pk0EaNAFSM=";
> +  };

Let's get the source from their GitLab [imcce_calceph/calceph](https://gitlab.obspm.fr/imcce_calceph/calceph)

```suggestion
{
  lib,
  stdenv,
  fetchFromGitlab,
  cmake,
  gfortran,
}:
stdenv.mkDerivation rec {
  pname = "calceph";
  version = "4.0.5";
  src = fetchFromGitlab {
    domain = "https://gitlab.obspm.fr";
    owner = "imcce_calceph";
    repo = "calceph";
    tag = "calceph_${builtins.replaceStrings [ "." ] [ "_" ] version}";
    hash = "sha256-s42PQd2LEN+zwglNDjhUoofv+RdVyvpD3Pk0EaNAFSM=";
  };
```
