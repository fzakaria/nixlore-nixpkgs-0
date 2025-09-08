From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: fix /usr/bin/getfacl path
Date: Mon, 08 Sep 2025 22:07:50 +0000
Message-ID: <441314.rc2331482250@nixpkgs.nixlore.dev>
In-Reply-To: <441314.patch.41f34ef183f1@nixpkgs.nixlore.dev>
References: <441314@nixpkgs.nixlore.dev> <441314.patch.41f34ef183f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441314#discussion_r2331482250
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
> @@ -62,6 +63,11 @@ python3Packages.buildPythonApplication rec {
>      pytest-cov-stub
>    ];
>  
> +  preConfigure = ''
> +    substituteInPlace lib/solaar/listener.py \
> +      --replace-fail /usr/bin/getfacl "${acl}/bin/getfacl"

```suggestion
      --replace-fail /usr/bin/getfacl "${lib.getExe' acl "getfacl"}"
```
