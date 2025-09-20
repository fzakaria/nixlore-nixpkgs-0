From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Sat, 20 Sep 2025 20:13:44 +0000
Message-ID: <438016.rc2365791608@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2365791608
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -54,6 +54,10 @@ buildPythonPackage rec {
>      hash = "sha256-EvNelorfLOpYLGGZ1RSq4+jk6emuCWCKBdUop24iLf4=";
>    };
>  
> +  patches = [
> +    ./patches/test_neighbors.patch

Instead of maintaining this patch which only serves to disable a test, it would probably be simpler to just disable the broken test via `disabledTest{Path}s`?
