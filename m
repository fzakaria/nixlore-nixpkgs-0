From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Fri, 09 Jan 2026 20:29:49 +0000
Message-ID: <446807.rc2677538088@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2677538088
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spf-engine/package.nix b/pkgs/by-name/sp/spf-engine/package.nix
> @@ -19,9 +14,9 @@ buildPythonApplication rec {
>      hash = "sha256-HUuMxYFCqItLFgMSnrkwfmJWqgFGyI1RWgmljb+jkWk=";
>    };
>  
> -  nativeBuildInputs = [ flit-core ];
> +  nativeBuildInputs = with python3Packages; [ flit-core ];

```suggestion
  build-system = with python3Packages; [ flit-core ];
```
