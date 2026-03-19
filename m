From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy-typing-compat: fix build
Date: Thu, 19 Mar 2026 00:59:03 +0000
Message-ID: <500986.rc2957102400@nixpkgs.nixlore.dev>
In-Reply-To: <500986.rc2956694169@nixpkgs.nixlore.dev>
References: <500986@nixpkgs.nixlore.dev> <500986.rc2956694169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500986#discussion_r2957102400
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
> @@ -17,6 +17,10 @@ buildPythonPackage rec {
>      hash = "sha256-WYgtI6r/BUolNtqAVkASzc4zSHZXvk15xZJbuHBfyrw=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.9,<0.10" "uv_build>=0.9,<=0.10"

Yeah that would work, but I dont really like the constraint being loose, and the build will break once more when upstream push new `pyproject.toml` anyway.
