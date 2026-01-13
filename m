From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Tue, 13 Jan 2026 21:35:04 +0000
Message-ID: <477313.rc2688197957@nixpkgs.nixlore.dev>
In-Reply-To: <477313.rc2688157226@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.rc2688157226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2688197957
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -117,6 +130,25 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> +  passthru.tests.sage =
> +    let
> +      sage' = sage.override {

That might be a good idea. Right now I'm basically doing
```nix
  environment.systemPackages = [
    (pkgs.sage.override {
      extraPythonPackages = ps: [
        ps.snappy
        ps.regina
      ];
      requireSageTests = false;
    })
  ];
````
in my `configuration.nix`.

Could try adding such a package in a future PR?
