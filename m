From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 14:54:58 +0000
Message-ID: <441728.rc2349281661@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338118745@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2349281661
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
>        cudaPackages312 = cudaPackages.overrideScope (final: prev: {
>          python3Packages = python.pkgs;

I guess like this:

```nix
{
  ...,

 pythonPackages,
}:

...

 passthru.tests = {
    qlora-train-and-merge =
      let
        cudaPackages312 = cudaPackages.overrideScope (
          final: prev: {
            python3Packages = pythonPackages;
          }
        );
      in
      ...
```

(I'm not very familiar with how splicing works for python stuff, just trying to help interpreting the comments above.)

I also don't know if you want to get a matching version of `pythonPackages`, since you mention `3.12` for the CUDA package set.
