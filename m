From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Sun, 14 Dec 2025 15:22:43 +0000
Message-ID: <453694.rc2617240947@nixpkgs.nixlore.dev>
In-Reply-To: <453694.rc2617198047@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.rc2617198047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2617240947
X-GitHub-Login: mxmlnkn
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

I am unsure why you want to set the libfuse path manually like this. Normally, it should be found automatically. If this is to force libfuse3 usage, for whatever reasons, on systems that also have libfuse2 installed by default, then you could wait for the next release, which will include https://github.com/mxmlnkn/mfusepy/pull/3. I'll aim to do a new release before Christmas. If this is done because mfusepy fails to find libfuse, then a bug report would be welcome, or you may have to set `LD_LIBRARY_PATH` or something similar.
