From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Tue, 22 Jul 2025 14:54:19 +0000
Message-ID: <427168.rc2222814739@nixpkgs.nixlore.dev>
In-Reply-To: <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2222814739
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd cortextool \
> +      --bash <($out/bin/cortextool --completion-script-bash) \
> +      --zsh <($out/bin/cortextool --completion-script-zsh)
> +  '';
> +
> +  meta = {

The checkPhase and installCheckPhase are controlled with separate enables.
```suggestion
  doCheck = true;

  passthru.updateScript = gitUpdater {
    url = "https://github.com/grafana/cortex-tools.git";
    rev-prefix = "v";
  };

  nativeBuildInputs = [ installShellFiles ];
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd cortextool \
      --bash <($out/bin/cortextool --completion-script-bash) \
      --zsh <($out/bin/cortextool --completion-script-zsh)
  
  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "version";

  meta = {
```
