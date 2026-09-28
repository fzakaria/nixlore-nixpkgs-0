From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-repair: 0.55.2 -> 0.63.5
Date: Mon, 28 Sep 2026 20:28:05 +0000
Message-ID: <567678.rc4126713442@nixpkgs.nixlore.dev>
In-Reply-To: <567678.patch.a607200fc1b4@nixpkgs.nixlore.dev>
References: <567678@nixpkgs.nixlore.dev> <567678.patch.a607200fc1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567678#discussion_r4126713442
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
> @@ -2,26 +2,30 @@
> [...]
>    };
>  
>    build-system = [ setuptools ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # "schema" extra, needed by the schema-aware repair tests.
> +  checkInputs = [ jsonschema ];

This should be in `nativeCheckInputs`, and in `optional-dependencies`
