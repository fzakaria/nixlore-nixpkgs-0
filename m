From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu, terraform: refactor, use finalAttrs pattern
Date: Wed, 04 Nov 2026 08:36:29 +0000
Message-ID: <582657.rc4465385676@nixpkgs.nixlore.dev>
In-Reply-To: <582657.patch.bf45990e8b12@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev> <582657.patch.bf45990e8b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657#discussion_r4465385676
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
> @@ -5,203 +5,170 @@
> [...]
> +
> +  postInstall = ''
> +    # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
> +    installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
> +  '';
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR

Could be replaced with `writableTmpDirAsHomeHook`, but also:

```nix
  nativeCheckInputs = [
    writableTmpDirAsHomeHook
    versionCheckHook
  ];

  doInstallCheck = true;
  versionCheckProgramArg = "version";
```

You can copy paste from my original PR.
