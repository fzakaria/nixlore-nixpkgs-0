From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Wed, 11 Feb 2026 20:21:05 +0000
Message-ID: <489221.rc2795328011@nixpkgs.nixlore.dev>
In-Reply-To: <489221.rc2790498280@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.rc2790498280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2795328011
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
> @@ -51,37 +57,75 @@ buildPythonPackage rec {
> [...]
> 
> -  pythonImportsCheck = [ "heatclient" ];
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = python-heatclient;
> +      command = "heat --version";
> +    };
> +  };

That is right : https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests-packages
