From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy-typing-compat: fix build
Date: Wed, 18 Mar 2026 22:57:27 +0000
Message-ID: <500986.rc2956694169@nixpkgs.nixlore.dev>
In-Reply-To: <500986.patch.fa2f1c52c992@nixpkgs.nixlore.dev>
References: <500986@nixpkgs.nixlore.dev> <500986.patch.fa2f1c52c992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500986#discussion_r2956694169
X-GitHub-Login: Sigmanificient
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

I think we could remove the constraint entirely here?
```suggestion
    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.9,<=0.10" "uv_build"
```
