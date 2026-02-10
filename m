From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stestrCheckHook: init
Date: Tue, 10 Feb 2026 22:00:26 +0000
Message-ID: <489221.rc2790498280@nixpkgs.nixlore.dev>
In-Reply-To: <489221.patch.3e0e730e1362@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev> <489221.patch.3e0e730e1362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221#discussion_r2790498280
X-GitHub-Login: ethancedwards8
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

tangentially related but I think `versionCheckHook` is preferred nowadays
