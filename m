From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oci-cli: 3.74.0 -> 3.76.0; Minor improvements
Date: Wed, 01 Apr 2026 21:23:19 +0000
Message-ID: <500664.rc3024736129@nixpkgs.nixlore.dev>
In-Reply-To: <500664.rc3024636503@nixpkgs.nixlore.dev>
References: <500664@nixpkgs.nixlore.dev> <500664.rc3024636503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500664#discussion_r3024736129
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
> @@ -100,6 +101,9 @@ py.pkgs.buildPythonApplication rec {
>      "oci_cli"
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

yes you are right, as per the reference manual
https://nixos.org/manual/nixpkgs/stable/#versioncheckhook
> Note that for [buildPythonPackage](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function) and [buildPythonApplication](https://nixos.org/manual/nixpkgs/stable/#buildpythonapplication-function), doInstallCheck is enabled by default.
