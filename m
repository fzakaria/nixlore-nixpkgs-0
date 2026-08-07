From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Fri, 07 Aug 2026 07:12:19 +0000
Message-ID: <549608.rc3734071151@nixpkgs.nixlore.dev>
In-Reply-To: <549608.rc3729748515@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.rc3729748515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3734071151
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>  
>    pythonRemoveDeps = [ "fixtures" ];
>  
> -  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.12") [ setuptools ];
> +  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.12") [ setuptools_80 ];

Removed setuptools. Built the package using `nix-build -A python3Packages.testtools` and ran Jenkins tests using `nix-build -A jenkins.tests`. Everything still builds and works.
