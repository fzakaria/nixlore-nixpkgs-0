From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.libcst: fix build
Date: Thu, 20 Nov 2025 01:11:50 +0000
Message-ID: <463335.rc2544015686@nixpkgs.nixlore.dev>
In-Reply-To: <463335.patch.e0e5c9358b6f@nixpkgs.nixlore.dev>
References: <463335@nixpkgs.nixlore.dev> <463335.patch.e0e5c9358b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463335#discussion_r2544015686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -58,7 +57,7 @@ buildPythonPackage rec {
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
>  
>    dependencies = [
> -    (if pythonOlder "3.13" then pyyaml else pyyaml-ft)
> +    (if pythonOlder "3.13" || pythonAtLeast "3.14" then pyyaml else pyyaml-ft)

```suggestion
    (if isPy313 then pyyaml-ft else pyyaml)
```
