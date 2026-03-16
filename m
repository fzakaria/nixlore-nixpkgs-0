From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-enhance: init at 0.5.1
Date: Mon, 16 Mar 2026 23:35:45 +0000
Message-ID: <498410.rc2943567435@nixpkgs.nixlore.dev>
In-Reply-To: <498410.patch.52dab99f6c6e@nixpkgs.nixlore.dev>
References: <498410@nixpkgs.nixlore.dev> <498410.patch.52dab99f6c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498410#discussion_r2943567435
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  checkFlags = [
> +    # requires network
> +    "-skip=TestFullOutput"
> +  ];
> +
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +  doInstallCheck = true;
> +

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd gh-enhance \
      --bash <($out/bin/gh-enhance completion bash) \
      --fish <($out/bin/gh-enhance completion fish) \
      --zsh <($out/bin/gh-enhance completion zsh)
  '';
```
