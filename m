From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Tue, 16 Dec 2025 15:39:40 +0000
Message-ID: <453694.rc2623800029@nixpkgs.nixlore.dev>
In-Reply-To: <453694.rc2617198047@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.rc2617198047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2623800029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "mxmlnkn";
> +    repo = "mfusepy";
> +    tag = "v${version}";
> +    hash = "sha256-a0F8zcPfKwkYgbXMrLZZ3+kkMfn+ohqoBFa98yNr8uE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace mfusepy.py \

I mean that hardcoding .so. will not work on darwin as darwin uses dylib.

Also using LD_LIBRARY_PATH is quite dirty and should be avoided if possible.
