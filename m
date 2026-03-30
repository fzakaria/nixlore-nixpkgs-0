From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 30 Mar 2026 22:54:54 +0000
Message-ID: <493089.rc3012583912@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3012583912
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/py";
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail 'setuptools~=77.0.3' setuptools
> +    patchShebangs protoc_plugin/plugin.py
> +    inv protoc
> +    inv type-stubs

How do you know we have to invoke these two tasks?
