From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 01:48:35 +0000
Message-ID: <494583.rc2972472722@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972448676@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972448676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972472722
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
> @@ -0,0 +1,45 @@
> +{
> +  stdenvNoCC,
> +  fetchpatch2,
> +  fetchurl,
> +}:
> +
> +stdenvNoCC.mkDerivation (final: {

It would look like

```nix
{
  applyPatches,
  fetchpatch2,
  fetchurl,
}:

applyPatches (final: {
  pname = "ceph-src";
  version = "20.2.0";

  src = fetchurl {
    url = "https://download.ceph.com/tarballs/ceph-${final.version}.tar.gz";
    hash = "sha256-jeBk1pgx7zJzOVOfIzx47IJ/o1HEDO2amRbwtBdMZoU=";
  };

  patches = [
    # required to be able to compile s3select against nixpkgs' arrow-cpp
    # See: https://github.com/ceph/s3select/pull/169
    (fetchpatch2 {
      name = "ceph-s3select-arrow-cpp-20.patch";
      url = "https://github.com/ceph/s3select/pull/169.diff?full_index=1";
      extraPrefix = "src/s3select/";
      stripLen = 1;
      hash = "sha256-0jn5X4jIdluCufFXWHeO6skMz6XQpliHkC1tPLK6dbk=";
    })
    # allows ceph-mgr to run on python 3.12
    # See: https://github.com/ceph/ceph/pull/66794
    (fetchurl {
      name = "ceph-upstream-pyo3-workaround.patch";
      url = "https://github.com/ceph/ceph/pull/66794.diff?full_index=1";
      hash = "sha256-+OrG9JpMOfZwtzAPJkBrzt+8BGKKiNjQMMpkJSHpGFo=";
    })
    # fixes issues when python3 is not on the PATH
    # See: https://github.com/ceph/ceph/pull/67904
    ./patches/0001-mgr-python-interpreter.patch
  ];
})
```
