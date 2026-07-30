From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aqua: init at 2.62.2
Date: Thu, 30 Jul 2026 20:04:30 +0000
Message-ID: <546548.rc3685889056@nixpkgs.nixlore.dev>
In-Reply-To: <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev> <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548#discussion_r3685889056
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --bash <("$out/bin/${mainProgram}" completion bash) \
> +      --zsh <("$out/bin/${mainProgram}" completion zsh) \
> +      --fish <("$out/bin/${mainProgram}" completion fish)
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${mainProgram}";

```suggestion
```
`versionCheckHook` already defaults to `${!outputBin}/bin/$NIX_MAIN_PROGRAM`, and `meta.mainProgram` is set, so this line can go
