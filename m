From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-discovery: fix vermin test dependency
Date: Wed, 28 Oct 2026 17:55:59 +0000
Message-ID: <578842.rc4404190616@nixpkgs.nixlore.dev>
In-Reply-To: <578842.rc4388846720@nixpkgs.nixlore.dev>
References: <578842@nixpkgs.nixlore.dev> <578842.rc4388846720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578842#discussion_r4404190616
X-GitHub-Login: FliegendeWurst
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

I also think that would be better.
