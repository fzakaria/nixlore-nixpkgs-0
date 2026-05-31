From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmify: init at 0.4.20
Date: Sun, 31 May 2026 16:23:30 +0000
Message-ID: <525507.rc3330556645@nixpkgs.nixlore.dev>
In-Reply-To: <525507.patch.46b194ca0e7c@nixpkgs.nixlore.dev>
References: <525507@nixpkgs.nixlore.dev> <525507.patch.46b194ca0e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525507#discussion_r3330556645
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helmify/package.nix b/pkgs/by-name/he/helmify/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.tag}"
> +    "-X main.date=19700101"
> +  ];
> +
> +  doCheck = true;
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
I made an error. `versionCheckHook` should be during the install phase and not the check phase. See https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
