From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Sun, 31 May 2026 16:13:40 +0000
Message-ID: <517531.rc3330543646@nixpkgs.nixlore.dev>
In-Reply-To: <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev> <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531#discussion_r3330543646
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/dahui/z13ctl/cmd.Version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];
```

I made an error. `versionCheckHook` should be during the intall phase and not the check phase. See https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
