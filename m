From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datashader: fix build
Date: Mon, 16 Mar 2026 22:55:05 +0000
Message-ID: <497939.rc2943433817@nixpkgs.nixlore.dev>
In-Reply-To: <497939.patch.25cd5546734d@nixpkgs.nixlore.dev>
References: <497939@nixpkgs.nixlore.dev> <497939.patch.25cd5546734d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497939#discussion_r2943433817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
> @@ -59,6 +59,10 @@ buildPythonPackage rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> +  disabledTestPaths = [
> +    "scripts/download_data.py"

Normally we add a comment above it saying: require network access, but the name of this test is pretty self-explanatory so I'm giving it a pass.
