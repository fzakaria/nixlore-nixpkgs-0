From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.16.2 -> 5.17
Date: Fri, 17 Apr 2026 07:29:01 +0000
Message-ID: <510728.rc3098577657@nixpkgs.nixlore.dev>
In-Reply-To: <510728.patch.6e1ada0d38e0@nixpkgs.nixlore.dev>
References: <510728@nixpkgs.nixlore.dev> <510728.patch.6e1ada0d38e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510728#discussion_r3098577657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
> @@ -47,36 +47,43 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    pytest-xdist
> +    gettext
> +  ]
> +  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
> +
> +  preCheck = ''
> +    export PATH=$out/bin:$PATH
> +  '';

```suggestion
```
You can remove this and add `addBinToPathHook` to `nativeCheckInputs` instead.
