From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Wed, 17 Dec 2025 02:16:53 +0000
Message-ID: <453694.rc2625354683@nixpkgs.nixlore.dev>
In-Reply-To: <453694.rc2617198047@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.rc2617198047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2625354683
X-GitHub-Login: kyehn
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

Import checks within the sandbox require FUSE. On macOS, need to install macFUSE, which is not included in nixpkgs. Since nixos lacks linker at runtime, installing FUSE is useless.
