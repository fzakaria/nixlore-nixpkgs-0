From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-discovery: fix vermin test dependency
Date: Tue, 27 Oct 2026 12:49:38 +0000
Message-ID: <578842.rc4388846720@nixpkgs.nixlore.dev>
In-Reply-To: <578842.patch.d4928584882c@nixpkgs.nixlore.dev>
References: <578842@nixpkgs.nixlore.dev> <578842.patch.d4928584882c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578842#discussion_r4388846720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
> @@ -44,7 +46,7 @@ buildPythonPackage (finalAttrs: {
>    nativeCheckInputs = [
>      pytest-mock
>      pytestCheckHook
> -    vermin
> +    (toPythonModule (vermin.override { python3Packages = python.pkgs; }))

Should we not add this to python-packages.nix instead?
