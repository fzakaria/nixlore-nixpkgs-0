From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Sat, 13 Dec 2025 22:47:53 +0000
Message-ID: <441555.rc2616576148@nixpkgs.nixlore.dev>
In-Reply-To: <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev> <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#discussion_r2616576148
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  # The program does not provide a --version flag.
> +  dontVersionCheck = true;
> +
> +  pythonRelaxDeps = [ "protobuf" ];
> +
> +  nativeCheckInputs = [ versionCheckHook ];

There's a logical inconsistency here. The comment states "Disable the version install check because the program does not provide a --version flag" and sets `dontVersionCheck = true`, but then `versionCheckHook` is added to `nativeCheckInputs`. 

If the version check is disabled with `dontVersionCheck = true`, then adding `versionCheckHook` to `nativeCheckInputs` serves no purpose. Either remove `versionCheckHook` from `nativeCheckInputs`, or remove the `dontVersionCheck = true` line if the program actually does support version checking.
```suggestion
  nativeCheckInputs = [ ];
```
