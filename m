From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmensamenu: migrate to by-name, modernize
Date: Sun, 03 Aug 2025 15:58:12 +0000
Message-ID: <430631.rc2250030162@nixpkgs.nixlore.dev>
In-Reply-To: <430631.patch.374fe458ca3e@nixpkgs.nixlore.dev>
References: <430631@nixpkgs.nixlore.dev> <430631.patch.374fe458ca3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430631#discussion_r2250030162
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmensamenu/package.nix b/pkgs/by-name/dm/dmensamenu/package.nix
> @@ -25,18 +24,18 @@ buildPythonApplication rec {
>      })
>    ];
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = with python3Packages; [

We could replace `propagatedBuildInputs` with `dependencies` while we're at it.
