From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Mon, 05 Jan 2026 14:37:14 +0000
Message-ID: <476401.rc2661723561@nixpkgs.nixlore.dev>
In-Reply-To: <476401.rc2659861622@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.rc2659861622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2661723561
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -30,12 +30,10 @@ let
>    pname = "torchvision";
>    version = "0.24.1";
>  in
> -buildPythonPackage {
> +(buildPythonPackage.override { stdenv = torch.stdenv; }) {

Changed that.
