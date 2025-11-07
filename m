From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnest2d, python3Packages.libsavitar: fix build with cmake4; python3Packages.libarcus, python3Packages.pynest2d: fix build
Date: Fri, 07 Nov 2025 16:44:36 +0000
Message-ID: <458513.rc2504535028@nixpkgs.nixlore.dev>
In-Reply-To: <458513.patch.1218c9ca216a@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev> <458513.patch.1218c9ca216a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513#discussion_r2504535028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
> @@ -22,11 +23,22 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake

This should probably also use substituteInPlace
