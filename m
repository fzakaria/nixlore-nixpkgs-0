From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 31 Mar 2026 17:55:27 +0000
Message-ID: <493089.rc3017436689@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3012583912@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3012583912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3017436689
X-GitHub-Login: Kharacternyk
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

Without the first one `modal` couldn't run because it failed to import from `modal_proto`, so I went to the repo, found this task, tried it, it fixed the issue. Without the second one autocomplete for the module was messed up, so I again went and  found `inv type-stubs`. These are also documented in their [AGENTS.md](https://github.com/modal-labs/modal-client/blob/d8ede1a7a222034f8a7f885269f49cbc485c48a0/AGENTS.md?plain=1#L18). I haven't found their actual PyPI publishing script, workflow or docs. Those might not be public.
