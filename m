From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.casaconfig: mark doCheck to false
Date: Sun, 19 Jul 2026 01:50:10 +0000
Message-ID: <543377.rc3609595611@nixpkgs.nixlore.dev>
In-Reply-To: <543377.patch.dd9047299d31@nixpkgs.nixlore.dev>
References: <543377@nixpkgs.nixlore.dev> <543377.patch.dd9047299d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543377#discussion_r3609595611
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
> @@ -20,6 +21,12 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [ certifi ];
>  
> +  pythonImportsCheck = [ "casaconfig" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  doCheck = false; # test requires network

What's the matter of adding a hook that provides a check phase but disable checks?

BTW does that import check thing work with this?
