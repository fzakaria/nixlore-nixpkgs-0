From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-docgen: fix build with structuredAttrs, clean up
Date: Tue, 16 Dec 2025 22:47:28 +0000
Message-ID: <471476.rc2625000411@nixpkgs.nixlore.dev>
In-Reply-To: <471476.patch.4388d2d0ce8c@nixpkgs.nixlore.dev>
References: <471476@nixpkgs.nixlore.dev> <471476.patch.4388d2d0ce8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471476#discussion_r2625000411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
> @@ -27,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
>      ninja
>    ];
>  
> -  pythonPath = with python3.pkgs; [
> +  propagatedBuildInputs = with python3.pkgs; [

I believe the [comment](https://github.com/NixOS/nixpkgs/commit/3e05cce97ca3ea9eee42a17c8bc0b89345b5d0b6) predates `dependencies` attribute. Also we should double check that this does not pollute dependents’ build environment (what we are trying in `postFixup`).
