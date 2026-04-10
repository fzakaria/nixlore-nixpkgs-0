From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Fri, 10 Apr 2026 19:29:57 +0000
Message-ID: <504125.rc3066350436@nixpkgs.nixlore.dev>
In-Reply-To: <504125.patch.99c94f59a7eb@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.patch.99c94f59a7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3066350436
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
> @@ -39,6 +46,30 @@ stdenv.mkDerivation rec {
>    patches = [ ./qml-path.patch ];
>    installTargets = [ "sub-src-install_subtargets" ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  checkPhase = ''

Do these checks needs to be necessarily defined here or can they be defined as a testing module as defined in https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/writing-nixos-tests.section.md? ( am no expert in packaging python, however I think that its better to use nixos's testing framework than run your own inside the drv if that is possible )
