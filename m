From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyk: 3.44.0 -> 3.45.0
Date: Fri, 19 Dec 2025 02:46:22 +0000
Message-ID: <466858.rc2633388247@nixpkgs.nixlore.dev>
In-Reply-To: <466858.patch.cc3142d712d9@nixpkgs.nixlore.dev>
References: <466858@nixpkgs.nixlore.dev> <466858.patch.cc3142d712d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466858#discussion_r2633388247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
> @@ -26,39 +25,33 @@ let
> [...]
> -    '')
> -  ];
> +  # Binary patch ÁNYK so it works with the JARs we fetch above (removing .internal. from some package names).
> +  anykSoapPatch = runCommandLocal "anyk-patch" { } ''
> +    mkdir $out
> +    cd $out
> +    ${unzip}/bin/unzip ${src}/application/abevjava.jar \
> +      hu/piller/enykp/niszws/ClientStubBuilder.class

```suggestion
  anykSoapPatch = runCommandLocal "anyk-patch" {
    nativeBuildInputs = [ unzip ];
  } ''
    mkdir $out
    cd $out
    unzip ${src}/application/abevjava.jar \
      hu/piller/enykp/niszws/ClientStubBuilder.class
```
