From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linear-cli: init at 1.5.0
Date: Mon, 05 Jan 2026 05:09:31 +0000
Message-ID: <476537.rc2660302376@nixpkgs.nixlore.dev>
In-Reply-To: <476537.patch.9cfdfb9a8f42@nixpkgs.nixlore.dev>
References: <476537@nixpkgs.nixlore.dev> <476537.patch.9cfdfb9a8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476537#discussion_r2660302376
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linear-cli/package.nix b/pkgs/by-name/li/linear-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    changelog = "https://github.com/schpet/linear-cli/blob/main/CHANGELOG.md";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ jupblb ];
> +    mainProgram = "linear";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    inherit platforms;
> +  };
> +}

We need to use `buildFHSEnv` for Linux and pass the `gcc` missing dependency.

Something like this:
```suggestion
{
  lib,
  stdenv,
  buildPackages,
  fetchurl,
  buildFHSEnv,
  installShellFiles,
  versionCheckHook,
}:

let
  pname = "linear-cli";
  version = "1.5.0";

  system = stdenv.hostPlatform.system;

  platformData = {
    aarch64-darwin = {
      suffix = "aarch64-apple-darwin";
      hash = "sha256-OnN+mH+tkmvquzHNFucdHvHtZPUu9MpF1lFJEyl44MU=";
    };
    x86_64-darwin = {
      suffix = "x86_64-apple-darwin";
      hash = "sha256-vvmKcv/vdIuyFHeDLtB6qSNKzfR+azncO11tLOaW9hc=";
    };
    aarch64-linux = {
      suffix = "aarch64-unknown-linux-gnu";
      hash = "sha256-sSek63aVfTcFRnmRdLJAA5moEDW++vvpMHbV7M17DXY=";
    };
    x86_64-linux = {
      suffix = "x86_64-unknown-linux-gnu";
      hash = "sha256-xd5D7r+HbrD5+C/5SfDhDq2hk533Cznoe1KUKsMI9wQ=";
    };
  };

  platform = platformData.${system} or (throw "${pname}: no upstream binary available for ${system}");

  src = fetchurl {
    url = "https://github.com/schpet/linear-cli/releases/download/v${version}/linear-${platform.suffix}.tar.xz";
    hash = platform.hash;
  };

  sourceRoot = "linear-${platform.suffix}";

  common = {
    nativeBuildInputs = [ installShellFiles ];
    nativeInstallCheckInputs = [ versionCheckHook ];
    doInstallCheck = true;
  };

  completionsInstall =
    let
      exe =
        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
          "$out/bin/linear"
        else
          lib.getExe buildPackages.linear-cli;
    in
    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
      installShellCompletion --cmd linear \
        --bash <(${exe} completions bash) \
        --fish <(${exe} completions fish) \
        --zsh <(${exe} completions zsh)
    '';

  meta = {
    description = "CLI for Linear issue tracker - list, start, and create PRs for issues";
    homepage = "https://github.com/schpet/linear-cli";
    changelog = "https://github.com/schpet/linear-cli/blob/main/CHANGELOG.md";
    license = lib.licenses.isc;
    maintainers = with lib.maintainers; [
      iamanaws
      jupblb
    ];
    mainProgram = "linear";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = builtins.attrNames platformData;
  };

  upstream = stdenv.mkDerivation {
    pname = "${pname}-upstream";
    inherit
      version
      src
      sourceRoot
      meta
      ;

    dontStrip = true;
    dontFixup = true;

    installPhase = ''
      runHook preInstall
      install -Dm755 linear $out/libexec/linear
      runHook postInstall
    '';
  };
in
if stdenv.hostPlatform.isLinux then
  buildFHSEnv (
    common
    // {
      inherit pname version meta;

      executableName = "linear";
      runScript = "${upstream}/libexec/linear";

      targetPkgs = pkgs: [
        pkgs.glibc
        pkgs.libgcc
      ];

      extraInstallCommands = completionsInstall;
    }
  )
else
  stdenv.mkDerivation (
    common
    // {
      inherit pname version meta;

      dontUnpack = true;

      dontStrip = true;
      dontFixup = true;

      installPhase = ''
        runHook preInstall
        mkdir -p $out/bin
        ln -s ${upstream}/libexec/linear $out/bin/linear
        runHook postInstall
      '';

      postInstall = completionsInstall;
    }
  )

```
