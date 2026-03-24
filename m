From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.0.30 -> 0.0.35
Date: Tue, 24 Mar 2026 23:46:19 +0000
Message-ID: <502963.rc2984952682@nixpkgs.nixlore.dev>
In-Reply-To: <502963.patch.d2dcbe90b81f@nixpkgs.nixlore.dev>
References: <502963@nixpkgs.nixlore.dev> <502963.patch.d2dcbe90b81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502963#discussion_r2984952682
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -81,51 +89,127 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } {
> [...]
> +    # `fa2F@2.5.7-pt` is not supported because:
> +    #     xFormers wasn't build with CUDA support: False
> +    ''
> +      rm -rf xformers
> +    ''
> +    # Display information about the installation
> +    + ''
> +      python -m xformers.info

```suggestion
      ${python.interpreter} -m xformers.info
```
