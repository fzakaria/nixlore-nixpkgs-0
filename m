From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytoolconfig: 1.3.1 -> 1.4.0
Date: Tue, 01 Dec 2026 11:03:21 +0000
Message-ID: <596001.rc4753112863@nixpkgs.nixlore.dev>
In-Reply-To: <596001.patch.e73fa499d03c@nixpkgs.nixlore.dev>
References: <596001@nixpkgs.nixlore.dev> <596001.patch.e73fa499d03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596001#discussion_r4753112863
X-GitHub-Login: mweinelt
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

That seems like a step backwards. Keep `concatAttrValues`, it was created for this precise purpose.
