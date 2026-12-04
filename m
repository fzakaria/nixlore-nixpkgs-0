From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytoolconfig: 1.3.1 -> 1.4.0
Date: Fri, 04 Dec 2026 12:35:03 +0000
Message-ID: <596001.rc4799859277@nixpkgs.nixlore.dev>
In-Reply-To: <596001.rc4753112863@nixpkgs.nixlore.dev>
References: <596001@nixpkgs.nixlore.dev> <596001.rc4753112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596001#discussion_r4799859277
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytoolconfig/default.nix b/pkgs/development/python-modules/pytoolconfig/default.nix
> @@ -61,16 +61,16 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>    ]
> -  ++ lib.concatAttrValues optional-dependencies;
> +  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);

Thanks
